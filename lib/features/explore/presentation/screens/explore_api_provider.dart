// New API method to fetch all explore data
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../core/constants/api_constants.dart';
import '../../../../core/network/api_client.dart';

class ExploreApiProvider {
  final ApiClient _apiClient;

  ExploreApiProvider(this._apiClient);

  // Simple pagination state management
  bool _isLoading = false;
  String? _error;
  List<dynamic> _products = [];
  List<dynamic> _stores = [];
  List<dynamic> _companies = [];
  List<dynamic> _services = [];
  List<dynamic> _vehicles = [];

  // Getters
  bool get isLoading => _isLoading;
  String? get error => _error;
  List<dynamic> get products => _products;
  List<dynamic> get stores => _stores;
  List<dynamic> get companies => _companies;
  List<dynamic> get services => _services;
  List<dynamic> get vehicles => _vehicles;

  // Load initial data
  Future<void> loadInitialData({int perPage = 20}) async {
    _error = null;
    _isLoading = true;

    try {
      // Load products if logged in
      await _loadProducts(1, perPage);

      // Load stores if logged in
      await _loadStores(1, perPage);

      // Load companies if logged in
      await _loadCompanies(1, perPage);

      // Load services (public)
      await _loadServices(1, perPage);

      // Load vehicles (public)
      await _loadVehicles(1, perPage);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
    }
  }

  Future<void> _loadProducts(int page, int perPage) async {
    try {
      final result = await fetchUnifiedData(
        type: 'products',
        page: page,
        perPage: perPage,
      );

      if (page == 1) {
        _products = result['data'];
      } else {
        _products.addAll(result['data']);
      }
    } catch (e) {
      // Skip on auth error (will show auth screen)
      if (e.toString().contains('Authentication required')) {
        _products = [];
      } else {
        rethrow;
      }
    }
  }

  Future<void> _loadStores(int page, int perPage) async {
    try {
      final result = await fetchUnifiedData(
        type: 'stores',
        page: page,
        perPage: perPage,
      );

      if (page == 1) {
        _stores = result['data'];
      } else {
        _stores.addAll(result['data']);
      }
    } catch (e) {
      if (e.toString().contains('Authentication required')) {
        _stores = [];
      } else {
        rethrow;
      }
    }
  }

  Future<void> _loadCompanies(int page, int perPage) async {
    try {
      final result = await fetchUnifiedData(
        type: 'companies',
        page: page,
        perPage: perPage,
      );

      if (page == 1) {
        _companies = result['data'];
      } else {
        _companies.addAll(result['data']);
      }
    } catch (e) {
      if (e.toString().contains('Authentication required')) {
        _companies = [];
      } else {
        rethrow;
      }
    }
  }

  Future<void> _loadServices(int page, int perPage) async {
    try {
      final result = await fetchUnifiedData(
        type: 'services',
        page: page,
        perPage: perPage,
      );

      if (page == 1) {
        _services = result['data'];
      } else {
        _services.addAll(result['data']);
      }
    } catch (e) {
      // Services should be public, rethrow error if not auth
      rethrow;
    }
  }

  Future<void> _loadVehicles(int page, int perPage) async {
    try {
      final result = await fetchUnifiedData(
        type: 'vehicles',
        page: page,
        perPage: perPage,
      );

      if (page == 1) {
        _vehicles = result['data'];
      } else {
        _vehicles.addAll(result['data']);
      }
    } catch (e) {
      if (e.toString().contains('Authentication required')) {
        _vehicles = [];
      } else {
        rethrow;
      }
    }
  }

  // Load more for specific type
  Future<bool> loadMore(String type, {int perPage = 20}) async {
    if (_isLoading) return false;

    final currentLength = _getCurrentLength(type);
    final page = (currentLength / perPage).ceil() + 1;

    try {
      _isLoading = true;

      switch (type) {
        case 'products':
          await _loadProducts(page, perPage);
          break;
        case 'stores':
          await _loadStores(page, perPage);
          break;
        case 'companies':
          await _loadCompanies(page, perPage);
          break;
        case 'services':
          await _loadServices(page, perPage);
          break;
        case 'vehicles':
          await _loadVehicles(page, perPage);
          break;
      }

      return _getCurrentLength(type) > currentLength; // Return true if more data was loaded
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _isLoading = false;
    }
  }

  int _getCurrentLength(String type) {
    switch (type) {
      case 'products':
        return _products.length;
      case 'stores':
        return _stores.length;
      case 'companies':
        return _companies.length;
      case 'services':
        return _services.length;
      case 'vehicles':
        return _vehicles.length;
      default:
        return 0;
    }
  }

  // Refresh specific type
  Future<void> refreshType(String type, {int perPage = 20}) async {
    try {
      _isLoading = true;

      switch (type) {
        case 'products':
          await _loadProducts(1, perPage);
          break;
        case 'stores':
          await _loadStores(1, perPage);
          break;
        case 'companies':
          await _loadCompanies(1, perPage);
          break;
        case 'services':
          await _loadServices(1, perPage);
          break;
        case 'vehicles':
          await _loadVehicles(1, perPage);
          break;
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
    }
  }

  Future<Map<String, dynamic>> fetchExploreData({int limit = 15}) async {
    try {
      return await _apiClient.get('/explore', queryParameters: {'limit': limit.toString()});
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  // Fetch paginated products for explore
  Future<Map<String, dynamic>> fetchPaginatedProducts({
    int page = 1,
    int perPage = 20,
    int? categoryId,
    String? query,
  }) async {
    try {
      final queryParams = {
        'page': page.toString(),
        'per_page': perPage.toString(),
      };

      if (categoryId != null) queryParams['category_id'] = categoryId.toString();
      if (query != null && query.isNotEmpty) queryParams['search'] = query;

      return await _apiClient.get('/products', queryParameters: queryParams);
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  // Fetch paginated stores for explore
  Future<Map<String, dynamic>> fetchPaginatedStores({
    int page = 1,
    int perPage = 20,
  }) async {
    try {
      final queryParams = {
        'page': page.toString(),
        'per_page': perPage.toString(),
      };

      return await _apiClient.get('/stores', queryParameters: queryParams);
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  // Fetch paginated companies for explore
  Future<Map<String, dynamic>> fetchPaginatedCompanies({
    int page = 1,
    int perPage = 20,
  }) async {
    try {
      final queryParams = {
        'page': page.toString(),
        'per_page': perPage.toString(),
      };

      return await _apiClient.get('/companies', queryParameters: queryParams);
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  // Fetch paginated services for explore
  Future<Map<String, dynamic>> fetchPaginatedServices({
    int page = 1,
    int perPage = 20,
  }) async {
    try {
      final queryParams = {
        'page': page.toString(),
        'per_page': perPage.toString(),
      };

      return await _apiClient.get('/services', queryParameters: queryParams);
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  Future<Map<String, dynamic>> filterData({
    String type = 'all',
    String query = '',
    int? categoryId,
    double? minPrice,
    double? maxPrice,
    String? brand,
    double? rating,
    int limit = 20,
    int page = 1,
  }) async {
    try {
      final queryParams = {
        'type': type,
        'limit': limit.toString(),
        'page': page.toString(),
      };

      if (query.isNotEmpty) queryParams['q'] = query;
      if (categoryId != null) queryParams['category_id'] = categoryId.toString();
      if (minPrice != null) queryParams['min_price'] = minPrice.toString();
      if (maxPrice != null) queryParams['max_price'] = maxPrice.toString();
      if (brand != null) queryParams['brand'] = brand;
      if (rating != null) queryParams['rating'] = rating.toString();

      return await _apiClient.get('/explore/filter', queryParameters: queryParams);
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  // Unified endpoint for paginated data with lazy loading
  Future<Map<String, dynamic>> fetchUnifiedData({
    String type = 'services', // products, stores, companies, services, vehicles
    int page = 1,
    int perPage = 15,
    String query = '',
    String category = '',
    String brand = '',
    double? minPrice,
    double? maxPrice,
    String region = '',
  }) async {
    try {
      final queryParams = {
        'type': type,
        'page': page.toString(),
        'per_page': perPage.toString(),
      };

      if (query.isNotEmpty) queryParams['q'] = query;
      if (category.isNotEmpty) queryParams['category'] = category;
      if (brand.isNotEmpty) queryParams['brand'] = brand;
      if (minPrice != null) queryParams['min_price'] = minPrice.toString();
      if (maxPrice != null) queryParams['max_price'] = maxPrice.toString();
      if (region.isNotEmpty) queryParams['region'] = region;

      return await _apiClient.get('/unified', queryParameters: queryParams);
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
}
