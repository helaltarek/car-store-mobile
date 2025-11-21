import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/constants/api_constants.dart';
import '../models/product_model.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> getProducts({
    String? search,
    int? categoryId,
    int? userId,
    bool? activeOnly,
    int? page,
    int? perPage,
  });

  Future<ProductModel> getProduct(int id);

  Future<List<ProductModel>> getRelatedProducts(int productId, {int? limit});

  Future<ProductModel> createProduct({
    required String name,
    String? description,
    required double price,
    required int stockQuantity,
    String? imageUrl,
    int? categoryId,
  });

  Future<ProductModel> updateProduct({
    required int id,
    String? name,
    String? description,
    double? price,
    int? stockQuantity,
    String? imageUrl,
    int? categoryId,
    bool? isActive,
  });

  Future<bool> deleteProduct(int id);
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final ApiClient apiClient;

  ProductRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<List<ProductModel>> getProducts({
    String? search,
    int? categoryId,
    int? userId,
    bool? activeOnly,
    int? page,
    int? perPage,
  }) async {
    try {
      final Map<String, String> queryParams = {};

      if (search != null && search.isNotEmpty) {
        queryParams['search'] = search;
      }
      if (categoryId != null) {
        queryParams['category_id'] = categoryId.toString();
      }
      if (userId != null) {
        queryParams['user_id'] = userId.toString();
      }
      if (activeOnly != null) {
        queryParams['is_active'] = activeOnly.toString();
      }
      if (page != null) {
        queryParams['page'] = page.toString();
      }
      if (perPage != null) {
        queryParams['per_page'] = perPage.toString();
      }

      final response = await apiClient.get(
        ApiConstants.productsEndpoint,
        queryParameters: queryParams,
      );

      // ApiClient handles status codes internally, so response is the data
      final data = response['data'];
      if (data is List) {
        return data.map((json) => ProductModel.fromJson(json)).toList();
      } else if (data is Map && data.containsKey('data')) {
        // Paginated response
        final products = data['data'] as List;
        return products.map((json) => ProductModel.fromJson(json)).toList();
      } else {
        throw ServerException('Invalid response format');
      }
    } catch (e) {
      if (e is ServerException) {
        rethrow;
      }
      throw ServerException('Network error: $e');
    }
  }

  @override
  Future<ProductModel> getProduct(int id) async {
    try {
      final response =
          await apiClient.get('${ApiConstants.productsEndpoint}/$id');

      // ApiClient handles status codes internally, so response is the data
      return ProductModel.fromJson(response['data']);
    } catch (e) {
      if (e is ServerException) {
        rethrow;
      }
      throw ServerException('Network error: $e');
    }
  }

  @override
  Future<List<ProductModel>> getRelatedProducts(int productId, {int? limit}) async {
    try {
      final Map<String, String> queryParams = {};
      if (limit != null) {
        queryParams['limit'] = limit.toString();
      }

      final response = await apiClient.get(
        '${ApiConstants.productsEndpoint}/$productId/related',
        queryParameters: queryParams,
      );

      // ApiClient handles status codes internally, so response is the data
      final data = response['data'];
      if (data is List) {
        return data.map((json) => ProductModel.fromJson(json)).toList();
      } else if (data is Map && data.containsKey('data')) {
        // Paginated response
        final products = data['data'] as List;
        return products.map((json) => ProductModel.fromJson(json)).toList();
      } else {
        throw ServerException('Invalid response format');
      }
    } catch (e) {
      if (e is ServerException) {
        rethrow;
      }
      throw ServerException('Network error: $e');
    }
  }

  @override
  Future<ProductModel> createProduct({
    required String name,
    String? description,
    required double price,
    required int stockQuantity,
    String? imageUrl,
    int? categoryId,
  }) async {
    try {
      final Map<String, dynamic> body = {
        'name': name,
      };

      if (description != null) body['description'] = description;
      if (price != null) body['price'] = price;
      if (stockQuantity != null) body['stock_quantity'] = stockQuantity;
      if (imageUrl != null) body['image_url'] = imageUrl;
      if (categoryId != null) body['category_id'] = categoryId;

      final response = await apiClient.post(
        ApiConstants.productsEndpoint,
        body,
      );

      // ApiClient handles status codes internally, so response is the data
      return ProductModel.fromJson(response['data']);
    } catch (e) {
      if (e is ServerException) {
        rethrow;
      }
      throw ServerException('Network error: $e');
    }
  }

  @override
  Future<ProductModel> updateProduct({
    required int id,
    String? name,
    String? description,
    double? price,
    int? stockQuantity,
    String? imageUrl,
    int? categoryId,
    bool? isActive,
  }) async {
    try {
      final Map<String, dynamic> body = {};

      if (name != null) body['name'] = name;
      if (description != null) body['description'] = description;
      if (price != null) body['price'] = price;
      if (stockQuantity != null) body['stock_quantity'] = stockQuantity;
      if (imageUrl != null) body['image_url'] = imageUrl;
      if (categoryId != null) body['category_id'] = categoryId;
      if (isActive != null) body['is_active'] = isActive;

      final response = await apiClient.put(
        '${ApiConstants.productsEndpoint}/$id',
        body,
      );

      // ApiClient handles status codes internally, so response is the data
      return ProductModel.fromJson(response['data']);
    } catch (e) {
      if (e is ServerException) {
        rethrow;
      }
      throw ServerException('Network error: $e');
    }
  }

  @override
  Future<bool> deleteProduct(int id) async {
    try {
      await apiClient.delete('${ApiConstants.productsEndpoint}/$id');

      // ApiClient handles status codes internally, so if no exception, success
      return true;
    } catch (e) {
      if (e is ServerException) {
        rethrow;
      }
      throw ServerException('Network error: $e');
    }
  }
}
