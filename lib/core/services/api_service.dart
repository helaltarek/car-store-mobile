import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ApiService {
  static const String _tokenKey = 'auth_token';
  static const String _baseUrl = 'http://localhost:8000/api'; // Update this for production

  final Dio _dio;
  final FlutterSecureStorage _secureStorage;

  ApiService()
      : _dio = Dio(BaseOptions(
          baseUrl: _baseUrl,
          connectTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 30),
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
        )),
        _secureStorage = const FlutterSecureStorage() {
    _setupInterceptors();
  }

  void _setupInterceptors() {
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        // Add authorization header if token exists
        final token = await _getToken();
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }

        // Log request in debug mode
        if (kDebugMode) {
          debugPrint('[API] ${DateTime.now()} ${options.method} ${options.uri}');
          if (options.data != null) {
            debugPrint('Request data: ${jsonEncode(options.data)}');
          }
        }

        return handler.next(options);
      },
      onResponse: (response, handler) async {
        // Log response in debug mode
        if (kDebugMode) {
          debugPrint('[API] ${DateTime.now()} ${response.requestOptions.method} ${response.requestOptions.uri} ${response.statusCode} ${response.realUri}');
        }

        return handler.next(response);
      },
      onError: (DioException error, handler) async {
        // Log error
        if (kDebugMode) {
          debugPrint('[API ERR] ${DateTime.now()} ${error.requestOptions.method} ${error.requestOptions.uri} ${error.response?.statusCode ?? 'No status'} -> ${error.message}');
          if (error.response?.data != null) {
            debugPrint('Error response: ${jsonEncode(error.response?.data)}');
          }
        }

        // Handle 401 (Unauthorized) - token might be expired
        if (error.response?.statusCode == 401) {
          // Clear invalid token
          await _clearToken();
          // You might want to emit logout event here
        }

        return handler.next(error);
      },
    ));
  }

  // Token management
  Future<String?> _getToken() async {
    try {
      return await _secureStorage.read(key: _tokenKey);
    } catch (e) {
      debugPrint('Error reading token: $e');
      return null;
    }
  }

  Future<void> _saveToken(String token) async {
    try {
      await _secureStorage.write(key: _tokenKey, value: token);
    } catch (e) {
      debugPrint('Error saving token: $e');
    }
  }

  Future<void> _clearToken() async {
    try {
      await _secureStorage.delete(key: _tokenKey);
    } catch (e) {
      debugPrint('Error clearing token: $e');
    }
  }

  // Helper method to parse ApiResponse
  ApiResponse<T> _parseResponse<T>(Response response, T Function(Map<String, dynamic>) fromJson) {
    final data = response.data as Map<String, dynamic>;
    final isSuccess = data['success'] == true;

    if (!isSuccess) {
      throw ApiException(
        message: data['message'] ?? 'Unknown error',
        errors: data['errors'] as Map<String, dynamic>?,
      );
    }

    return ApiResponse<T>(
      success: true,
      data: fromJson(data['data']),
      message: data['message'],
    );
  }

  ApiResponse<T> _parsePaginatedResponse<T>(Response response, T Function(Map<String, dynamic>) fromJson) {
    final data = response.data as Map<String, dynamic>;
    final isSuccess = data['success'] == true;

    if (!isSuccess) {
      throw ApiException(
        message: data['message'] ?? 'Unknown error',
        errors: data['errors'] as Map<String, dynamic>?,
      );
    }

    return ApiResponse<T>.paginated(
      success: true,
      data: fromJson(data['data']),
      meta: PaginationMeta.fromJson(data['meta']),
      message: data['message'],
    );
  }

  // Authentication methods
  Future<ApiResponse<AuthResponse>> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
  }) async {
    try {
      final response = await _dio.post('/auth/register', data: {
        'name': name,
        'email': email,
        'password': password,
        'password_confirmation': passwordConfirmation,
      });

      final authResponse = _parseResponse(response, AuthResponse.fromJson);
      await _saveToken(authResponse.data!.accessToken);
      return authResponse;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<ApiResponse<AuthResponse>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post('/auth/login', data: {
        'email': email,
        'password': password,
      });

      final authResponse = _parseResponse(response, AuthResponse.fromJson);
      await _saveToken(authResponse.data!.accessToken);
      return authResponse;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<ApiResponse<Map<String, dynamic>>> logout() async {
    try {
      final response = await _dio.post('/auth/logout');
      await _clearToken();
      return _parseResponse(response, (data) => data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<ApiResponse<User>> getProfile() async {
    try {
      final response = await _dio.get('/auth/profile');
      return _parseResponse(response, User.fromJson);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<ApiResponse<User>> updateProfile({
    String? name,
    String? phone,
    String? avatar,
  }) async {
    try {
      final response = await _dio.put('/auth/profile', data: {
        if (name != null) 'name': name,
        if (phone != null) 'phone': phone,
        if (avatar != null) 'avatar': avatar,
      });
      return _parseResponse(response, User.fromJson);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<ApiResponse<User>> checkAuth() async {
    try {
      final response = await _dio.get('/auth/check');
      return _parseResponse(response, User.fromJson);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // Media methods
  Future<ApiResponse<MediaUploadResponse>> uploadMedia(File file) async {
    try {
      final formData = FormData.fromMap({
        'file': MultipartFile.fromFileSync(file.path, filename: file.path.split('/').last),
      });

      final response = await _dio.post(
        '/media/upload',
        data: formData,
        options: Options(
          contentType: 'multipart/form-data',
        ),
      );

      return _parseResponse(response, MediaUploadResponse.fromJson);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // Product methods
  Future<ApiResponse<List<Product>>> getProducts({
    int page = 1,
    int? perPage,
    String? search,
    int? category,
    double? minPrice,
    double? maxPrice,
    int? storeId,
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'page': page,
        if (perPage != null) 'per_page': perPage,
        if (search != null && search.isNotEmpty) 'search': search,
        if (category != null) 'category': category,
        if (minPrice != null) 'min_price': minPrice,
        if (maxPrice != null) 'max_price': maxPrice,
        if (storeId != null) 'store_id': storeId,
      };

      final response = await _dio.get('/products', queryParameters: queryParams);
      return _parsePaginatedResponse(response, (data) {
        final items = data as List;
        return items.map((item) => Product.fromJson(item)).toList();
      });
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<ApiResponse<Product>> getProduct(int id) async {
    try {
      final response = await _dio.get('/products/$id');
      return _parseResponse(response, Product.fromJson);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<ApiResponse<Product>> createProduct(Map<String, dynamic> productData) async {
    try {
      final response = await _dio.post('/products', data: productData);
      return _parseResponse(response, Product.fromJson);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<ApiResponse<Product>> updateProduct(int id, Map<String, dynamic> productData) async {
    try {
      final response = await _dio.put('/products/$id', data: productData);
      return _parseResponse(response, Product.fromJson);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<ApiResponse<void>> deleteProduct(int id) async {
    try {
      final response = await _dio.delete('/products/$id');
      return ApiResponse(success: response.data['success'] == true, data: null);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<ApiResponse<List<Product>>> getRelatedProducts(int productId) async {
    try {
      final response = await _dio.get('/products/$productId/related');
      return _parseResponse(response, (data) {
        final items = data as List;
        return items.map((item) => Product.fromJson(item)).toList();
      });
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // Cart methods (similar patterns for other resources)
  // Add cart methods here...

  // Favorite methods
  Future<ApiResponse<List<Favorite>>> getFavorites() async {
    try {
      final response = await _dio.get('/favorites');
      return _parsePaginatedResponse(response, (data) {
        final items = data as List;
        return items.map((item) => Favorite.fromJson(item)).toList();
      });
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<ApiResponse<Favorite>> addToFavorites({
    required String favorableType,
    required int favorableId,
    String? notes,
  }) async {
    try {
      final response = await _dio.post('/favorites', data: {
        'favorable_type': favorableType,
        'favorable_id': favorableId,
        if (notes != null) 'notes': notes,
      });
      return _parseResponse(response, Favorite.fromJson);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<ApiResponse<Map<String, dynamic>>> checkFavorite({
    required String favorableType,
    required int favorableId,
  }) async {
    try {
      final response = await _dio.post('/favorites/check', data: {
        'favorable_type': favorableType,
        'favorable_id': favorableId,
      });
      return _parseResponse(response, (data) => data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<ApiResponse<void>> removeFavorite(int id) async {
    try {
      final response = await _dio.delete('/favorites/$id');
      return ApiResponse(success: response.data['success'] == true, data: null);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // Search methods
  Future<ApiResponse<Map<String, dynamic>>> search({
    required String query,
    int page = 1,
    int perPage = 20,
  }) async {
    try {
      final response = await _dio.get('/search', queryParameters: {
        'q': query,
        'page': page,
        'per_page': perPage,
      });
      return _parseResponse(response, (data) => data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<ApiResponse<Map<String, dynamic>>> explore({
    int? category,
    double? minPrice,
    double? maxPrice,
    String? location,
    double? rating,
    int page = 1,
    int perPage = 20,
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'page': page,
        'per_page': perPage,
        if (category != null) 'category': category,
        if (minPrice != null) 'min_price': minPrice,
        if (maxPrice != null) 'max_price': maxPrice,
        if (location != null && location.isNotEmpty) 'location': location,
        if (rating != null) 'rating': rating,
      };

      final response = await _dio.get('/explore', queryParameters: queryParams);
      return _parseResponse(response, (data) => data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<ApiResponse<Map<String, dynamic>>> unifiedSearch({
    int? category,
    double? minPrice,
    double? maxPrice,
    String? location,
    double? rating,
    int page = 1,
    int perPage = 20,
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'page': page,
        'per_page': perPage,
        if (category != null) 'category': category,
        if (minPrice != null) 'min_price': minPrice,
        if (maxPrice != null) 'max_price': maxPrice,
        if (location != null && location.isNotEmpty) 'location': location,
        if (rating != null) 'rating': rating,
      };

      final response = await _dio.get('/unified', queryParameters: queryParams);
      return _parseResponse(response, (data) => data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // Error handling
  Exception _handleError(DioException error) {
    if (error.response != null) {
      final data = error.response!.data;
      if (data is Map<String, dynamic>) {
        return ApiException(
          message: data['message'] ?? 'API Error',
          errors: data['errors'] as Map<String, dynamic>?,
          statusCode: error.response!.statusCode,
        );
      }
    }

    return ApiException(message: error.message ?? 'Network error');
  }
}

// Response models
class ApiResponse<T> {
  final bool success;
  final T? data;
  final String? message;
  final PaginationMeta? meta;

  ApiResponse({
    required this.success,
    this.data,
    this.message,
    this.meta,
  });

  factory ApiResponse.paginated({
    required bool success,
    T? data,
    PaginationMeta? meta,
    String? message,
  }) {
    return ApiResponse(
      success: success,
      data: data,
      message: message,
      meta: meta,
    );
  }
}

class PaginationMeta {
  final int page;
  final int perPage;
  final int total;
  final int lastPage;

  PaginationMeta({
    required this.page,
    required this.perPage,
    required this.total,
    required this.lastPage,
  });

  factory PaginationMeta.fromJson(Map<String, dynamic> json) {
    return PaginationMeta(
      page: json['page'],
      perPage: json['per_page'],
      total: json['total'],
      lastPage: json['last_page'],
    );
  }
}

class ApiException implements Exception {
  final String message;
  final Map<String, dynamic>? errors;
  final int? statusCode;

  ApiException({
    required this.message,
    this.errors,
    this.statusCode,
  });

  @override
  String toString() => message;
}

// Data models (you'll need to create these based on your backend models)
class AuthResponse {
  final String accessToken;
  final String tokenType;
  final int expiresIn;
  final User user;

  AuthResponse({
    required this.accessToken,
    required this.tokenType,
    required this.expiresIn,
    required this.user,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      accessToken: json['access_token'],
      tokenType: json['token_type'],
      expiresIn: json['expires_in'],
      user: User.fromJson(json['user']),
    );
  }
}

class User {
  final int id;
  final String name;
  final String email;
  final String? phone;
  final String? avatar;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.avatar,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      avatar: json['avatar'],
    );
  }
}

class MediaUploadResponse {
  final int id;
  final String url;
  final String filename;
  final String mimeType;
  final int size;

  MediaUploadResponse({
    required this.id,
    required this.url,
    required this.filename,
    required this.mimeType,
    required this.size,
  });

  factory MediaUploadResponse.fromJson(Map<String, dynamic> json) {
    return MediaUploadResponse(
      id: json['id'],
      url: json['url'],
      filename: json['filename'],
      mimeType: json['mime_type'],
      size: json['size'],
    );
  }
}

class Product {
  final int id;
  final String name;
  final String? description;
  final double price;
  final int stockQuantity;
  final int? categoryId;
  final int? storeId;
  final bool isActive;
  final String? imageUrl;
  final double? rating;
  final int? reviewCount;

  Product({
    required this.id,
    required this.name,
    this.description,
    required this.price,
    required this.stockQuantity,
    this.categoryId,
    this.storeId,
    required this.isActive,
    this.imageUrl,
    this.rating,
    this.reviewCount,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      price: json['price'].toDouble(),
      stockQuantity: json['stock_quantity'],
      categoryId: json['category_id'],
      storeId: json['store_id'],
      isActive: json['is_active'] ?? true,
      imageUrl: json['image_url'],
      rating: json['rating']?.toDouble(),
      reviewCount: json['review_count'],
    );
  }
}

class Favorite {
  final int id;
  final String favorableType;
  final int favorableId;
  final int userId;

  Favorite({
    required this.id,
    required this.favorableType,
    required this.favorableId,
    required this.userId,
  });

  factory Favorite.fromJson(Map<String, dynamic> json) {
    return Favorite(
      id: json['id'],
      favorableType: json['favorable_type'],
      favorableId: json['favorable_id'],
      userId: json['user_id'],
    );
  }
}
