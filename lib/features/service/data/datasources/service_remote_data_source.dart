import 'package:dartz/dartz.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../../domain/entities/service_entity.dart';

abstract class ServiceRemoteDataSource {
  Future<List<ServiceEntity>> getServices({
    String? search,
    String? category,
    String? sortBy,
    String? sortDirection,
  });

  Future<ServiceEntity> getService(int id);

  Future<ServiceEntity> createService({
    required String name,
    required String description,
    required double price,
    required String duration,
    required String category,
    List<String>? images,
  });

  Future<ServiceEntity> updateService({
    required int id,
    String? name,
    String? description,
    double? price,
    String? duration,
    String? category,
    List<String>? images,
  });

  Future<bool> deleteService(int id);
}

class ServiceRemoteDataSourceImpl implements ServiceRemoteDataSource {
  final ApiClient apiClient;

  ServiceRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<List<ServiceEntity>> getServices({
    String? search,
    String? category,
    String? sortBy,
    String? sortDirection,
  }) async {
    try {
      final queryParams = <String, String>{};

      if (search != null) queryParams['search'] = search;
      if (category != null) queryParams['category'] = category;
      if (sortBy != null) queryParams['sort_by'] = sortBy;
      if (sortDirection != null) queryParams['sort_direction'] = sortDirection;

      final response = await apiClient.get(
        '/services',
        queryParameters: queryParams,
      );

      final services = (response['data'] as List<dynamic>? ?? response as List<dynamic>)
          .map((json) => ServiceEntity.fromJson(json))
          .toList();

      return services;
    } on Exception catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<ServiceEntity> getService(int id) async {
    try {
      final response = await apiClient.get('/services/$id');

      return ServiceEntity.fromJson(response);
    } on Exception catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<ServiceEntity> createService({
    required String name,
    required String description,
    required double price,
    required String duration,
    required String category,
    List<String>? images,
  }) async {
    try {
      final requestData = {
        'name': name,
        'description': description,
        'price': price,
        'category': category,
        if (duration.isNotEmpty) 'duration': duration,
        if (images != null && images.isNotEmpty) 'images': images,
      };

      final response = await apiClient.post('/services', requestData);

      return ServiceEntity.fromJson(response);
    } on Exception catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<ServiceEntity> updateService({
    required int id,
    String? name,
    String? description,
    double? price,
    String? duration,
    String? category,
    List<String>? images,
  }) async {
    try {
      final requestData = <String, dynamic>{};

      if (name != null) requestData['name'] = name;
      if (description != null) requestData['description'] = description;
      if (price != null) requestData['price'] = price;
      if (duration != null) requestData['duration'] = duration;
      if (category != null) requestData['category'] = category;
      if (images != null && images.isNotEmpty) requestData['images'] = images;

      final response = await apiClient.put('/services/$id', requestData);

      return ServiceEntity.fromJson(response);
    } on Exception catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<bool> deleteService(int id) async {
    try {
      await apiClient.delete('/services/$id');
      return true;
    } on Exception catch (e) {
      throw ServerException(e.toString());
    }
  }
}
