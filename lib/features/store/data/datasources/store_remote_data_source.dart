import '../../../../core/constants/api_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../models/store_model.dart';

abstract class StoreRemoteDataSource {
  Future<List<StoreModel>> getStores({
    String? search,
    bool? verifiedOnly,
    bool? activeOnly,
    int? page,
    int? perPage,
  });

  Future<StoreModel> getStore(int id);

  Future<StoreModel> createStore({
    required String name,
    String? description,
    String? logoUrl,
    String? coverImageUrl,
    String? phone,
    String? email,
    String? address,
    double? latitude,
    double? longitude,
    String? openingTime,
    String? closingTime,
    List<String>? workingDays,
  });

  Future<StoreModel> updateStore({
    required int id,
    String? name,
    String? description,
    String? logoUrl,
    String? coverImageUrl,
    String? phone,
    String? email,
    String? address,
    double? latitude,
    double? longitude,
    String? openingTime,
    String? closingTime,
    List<String>? workingDays,
    bool? isActive,
  });

  Future<bool> deleteStore(int id);

  Future<StoreModel> verifyStore(int id);
}

class StoreRemoteDataSourceImpl implements StoreRemoteDataSource {
  final ApiClient apiClient;

  StoreRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<List<StoreModel>> getStores({
    String? search,
    bool? verifiedOnly,
    bool? activeOnly,
    int? page,
    int? perPage,
  }) async {
    try {
      final Map<String, String> queryParams = {};

      if (search != null && search.isNotEmpty) {
        queryParams['search'] = search;
      }
      if (verifiedOnly != null) {
        queryParams['verified_only'] = verifiedOnly.toString();
      }
      if (activeOnly != null) {
        queryParams['active_only'] = activeOnly.toString();
      }
      if (page != null) {
        queryParams['page'] = page.toString();
      }
      if (perPage != null) {
        queryParams['per_page'] = perPage.toString();
      }

      final response = await apiClient.get(
        ApiConstants.storesEndpoint,
        queryParameters: queryParams,
      );

      // ApiClient handles status codes internally, so response is the data
      final data = response['data'];
      if (data is List) {
        return data.map((json) => StoreModel.fromJson(json)).toList();
      } else if (data is Map && data.containsKey('data')) {
        // Paginated response
        final stores = data['data'] as List;
        return stores.map((json) => StoreModel.fromJson(json)).toList();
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
  Future<StoreModel> getStore(int id) async {
    try {
      final response =
          await apiClient.get('${ApiConstants.storesEndpoint}/$id');

      // ApiClient handles status codes internally, so response is the data
      return StoreModel.fromJson(response['data']);
    } catch (e) {
      if (e is ServerException) {
        rethrow;
      }
      throw ServerException('Network error: $e');
    }
  }

  @override
  Future<StoreModel> createStore({
    required String name,
    String? description,
    String? logoUrl,
    String? coverImageUrl,
    String? phone,
    String? email,
    String? address,
    double? latitude,
    double? longitude,
    String? openingTime,
    String? closingTime,
    List<String>? workingDays,
  }) async {
    try {
      final Map<String, dynamic> body = {
        'name': name,
      };

      if (description != null) body['description'] = description;
      if (logoUrl != null) body['logo_url'] = logoUrl;
      if (coverImageUrl != null) body['cover_image_url'] = coverImageUrl;
      if (phone != null) body['phone'] = phone;
      if (email != null) body['email'] = email;
      if (address != null) body['address'] = address;
      if (latitude != null) body['latitude'] = latitude;
      if (longitude != null) body['longitude'] = longitude;
      if (openingTime != null) body['opening_time'] = openingTime;
      if (closingTime != null) body['closing_time'] = closingTime;
      if (workingDays != null) body['working_days'] = workingDays;

      final response = await apiClient.post(
        ApiConstants.storesEndpoint,
        body,
      );

      // ApiClient handles status codes internally, so response is the data
      return StoreModel.fromJson(response['data']);
    } catch (e) {
      if (e is ServerException) {
        rethrow;
      }
      throw ServerException('Network error: $e');
    }
  }

  @override
  Future<StoreModel> updateStore({
    required int id,
    String? name,
    String? description,
    String? logoUrl,
    String? coverImageUrl,
    String? phone,
    String? email,
    String? address,
    double? latitude,
    double? longitude,
    String? openingTime,
    String? closingTime,
    List<String>? workingDays,
    bool? isActive,
  }) async {
    try {
      final Map<String, dynamic> body = {};

      if (name != null) body['name'] = name;
      if (description != null) body['description'] = description;
      if (logoUrl != null) body['logo_url'] = logoUrl;
      if (coverImageUrl != null) body['cover_image_url'] = coverImageUrl;
      if (phone != null) body['phone'] = phone;
      if (email != null) body['email'] = email;
      if (address != null) body['address'] = address;
      if (latitude != null) body['latitude'] = latitude;
      if (longitude != null) body['longitude'] = longitude;
      if (openingTime != null) body['opening_time'] = openingTime;
      if (closingTime != null) body['closing_time'] = closingTime;
      if (workingDays != null) body['working_days'] = workingDays;
      if (isActive != null) body['is_active'] = isActive;

      final response = await apiClient.put(
        '${ApiConstants.storesEndpoint}/$id',
        body,
      );

      // ApiClient handles status codes internally, so response is the data
      return StoreModel.fromJson(response['data']);
    } catch (e) {
      if (e is ServerException) {
        rethrow;
      }
      throw ServerException('Network error: $e');
    }
  }

  @override
  Future<bool> deleteStore(int id) async {
    try {
      await apiClient.delete('${ApiConstants.storesEndpoint}/$id');

      // ApiClient handles status codes internally, so if no exception, success
      return true;
    } catch (e) {
      if (e is ServerException) {
        rethrow;
      }
      throw ServerException('Network error: $e');
    }
  }

  @override
  Future<StoreModel> verifyStore(int id) async {
    try {
      final response = await apiClient
          .patch('${ApiConstants.storesEndpoint}/$id/verify', {});

      // ApiClient handles status codes internally, so response is the data
      return StoreModel.fromJson(response['data']);
    } catch (e) {
      if (e is ServerException) {
        rethrow;
      }
      throw ServerException('Network error: $e');
    }
  }
}
