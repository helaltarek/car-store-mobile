import '../../../../core/constants/api_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../models/company_model.dart';

abstract class CompanyRemoteDataSource {
  Future<List<CompanyModel>> getCompanies({
    String? search,
    bool? verifiedOnly,
    bool? activeOnly,
    int? page,
    int? perPage,
  });

  Future<CompanyModel> getCompany(int id);

  Future<CompanyModel> createCompany({
    required String name,
    String? description,
    String? logoUrl,
    String? coverImageUrl,
    String? website,
    String? phone,
    String? email,
    String? address,
    double? latitude,
    double? longitude,
    String? industry,
    int? employeeCount,
    double? yearlyRevenue,
  });

  Future<CompanyModel> updateCompany({
    required int id,
    String? name,
    String? description,
    String? logoUrl,
    String? coverImageUrl,
    String? website,
    String? phone,
    String? email,
    String? address,
    double? latitude,
    double? longitude,
    String? industry,
    int? employeeCount,
    double? yearlyRevenue,
    bool? isActive,
  });

  Future<bool> deleteCompany(int id);

  Future<CompanyModel> verifyCompany(int id);
}

class CompanyRemoteDataSourceImpl implements CompanyRemoteDataSource {
  final ApiClient apiClient;

  CompanyRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<List<CompanyModel>> getCompanies({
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
        ApiConstants.companiesEndpoint,
        queryParameters: queryParams,
      );

      // ApiClient handles status codes internally, so response is the data
      final data = response['data'];
      if (data is List) {
        return data.map((json) => CompanyModel.fromJson(json)).toList();
      } else if (data is Map && data.containsKey('data')) {
        // Paginated response
        final companies = data['data'] as List;
        return companies.map((json) => CompanyModel.fromJson(json)).toList();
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
  Future<CompanyModel> getCompany(int id) async {
    try {
      final response =
          await apiClient.get('${ApiConstants.companiesEndpoint}/$id');

      // ApiClient handles status codes internally, so response is the data
      return CompanyModel.fromJson(response['data']);
    } catch (e) {
      if (e is ServerException) {
        rethrow;
      }
      throw ServerException('Network error: $e');
    }
  }

  @override
  Future<CompanyModel> createCompany({
    required String name,
    String? description,
    String? logoUrl,
    String? coverImageUrl,
    String? website,
    String? phone,
    String? email,
    String? address,
    double? latitude,
    double? longitude,
    String? industry,
    int? employeeCount,
    double? yearlyRevenue,
  }) async {
    try {
      final Map<String, dynamic> body = {
        'name': name,
      };

      if (description != null) body['description'] = description;
      if (logoUrl != null) body['logo_url'] = logoUrl;
      if (coverImageUrl != null) body['cover_image_url'] = coverImageUrl;
      if (website != null) body['website'] = website;
      if (phone != null) body['phone'] = phone;
      if (email != null) body['email'] = email;
      if (address != null) body['address'] = address;
      if (latitude != null) body['latitude'] = latitude;
      if (longitude != null) body['longitude'] = longitude;
      if (industry != null) body['industry'] = industry;
      if (employeeCount != null) body['employee_count'] = employeeCount;
      if (yearlyRevenue != null) body['yearly_revenue'] = yearlyRevenue;

      final response = await apiClient.post(
        ApiConstants.companiesEndpoint,
        body,
      );

      // ApiClient handles status codes internally, so response is the data
      return CompanyModel.fromJson(response['data']);
    } catch (e) {
      if (e is ServerException) {
        rethrow;
      }
      throw ServerException('Network error: $e');
    }
  }

  @override
  Future<CompanyModel> updateCompany({
    required int id,
    String? name,
    String? description,
    String? logoUrl,
    String? coverImageUrl,
    String? website,
    String? phone,
    String? email,
    String? address,
    double? latitude,
    double? longitude,
    String? industry,
    int? employeeCount,
    double? yearlyRevenue,
    bool? isActive,
  }) async {
    try {
      final Map<String, dynamic> body = {};

      if (name != null) body['name'] = name;
      if (description != null) body['description'] = description;
      if (logoUrl != null) body['logo_url'] = logoUrl;
      if (coverImageUrl != null) body['cover_image_url'] = coverImageUrl;
      if (website != null) body['website'] = website;
      if (phone != null) body['phone'] = phone;
      if (email != null) body['email'] = email;
      if (address != null) body['address'] = address;
      if (latitude != null) body['latitude'] = latitude;
      if (longitude != null) body['longitude'] = longitude;
      if (industry != null) body['industry'] = industry;
      if (employeeCount != null) body['employee_count'] = employeeCount;
      if (yearlyRevenue != null) body['yearly_revenue'] = yearlyRevenue;
      if (isActive != null) body['is_active'] = isActive;

      final response = await apiClient.put(
        '${ApiConstants.companiesEndpoint}/$id',
        body,
      );

      // ApiClient handles status codes internally, so response is the data
      return CompanyModel.fromJson(response['data']);
    } catch (e) {
      if (e is ServerException) {
        rethrow;
      }
      throw ServerException('Network error: $e');
    }
  }

  @override
  Future<bool> deleteCompany(int id) async {
    try {
      await apiClient.delete('${ApiConstants.companiesEndpoint}/$id');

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
  Future<CompanyModel> verifyCompany(int id) async {
    try {
      final response = await apiClient
          .patch('${ApiConstants.companiesEndpoint}/$id/verify', {});

      // ApiClient handles status codes internally, so response is the data
      return CompanyModel.fromJson(response['data']);
    } catch (e) {
      if (e is ServerException) {
        rethrow;
      }
      throw ServerException('Network error: $e');
    }
  }
}
