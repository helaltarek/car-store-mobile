import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../core/constants/api_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../services/api_service.dart';
import '../models/vehicle_model.dart';

abstract class VehicleRemoteDataSource {
  Future<List<VehicleModel>> getVehicles();
  Future<VehicleModel> getVehicleById(int id);
  Future<List<VehicleModel>> searchVehicles(String query);
}

class VehicleRemoteDataSourceImpl implements VehicleRemoteDataSource {
  final http.Client client;

  VehicleRemoteDataSourceImpl({required this.client});

  @override
  Future<List<VehicleModel>> getVehicles() async {
    try {
      final headers = await ApiService.getHeaders(auth: false);
      final response = await client.get(
        Uri.parse('${ApiService.baseUrl}${ApiConstants.vehiclesEndpoint}'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        List<dynamic> vehiclesData = [];
        if (data is List) {
          vehiclesData = data;
        } else if (data is Map && data['data'] != null) {
          vehiclesData = data['data'];
        }

        return vehiclesData
            .map((json) => VehicleModel.fromJson(json))
            .toList();
      } else {
        throw ServerException('Failed to load vehicles');
      }
    } catch (e) {
      throw ServerException('Server error: $e');
    }
  }

  @override
  Future<VehicleModel> getVehicleById(int id) async {
    try {
      final headers = await ApiService.getHeaders(auth: false);
      final response = await client.get(
        Uri.parse('${ApiService.baseUrl}${ApiConstants.vehiclesEndpoint}/$id'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final vehicleData = data is Map ? data['data'] ?? data : data;
        return VehicleModel.fromJson(vehicleData);
      } else {
        throw ServerException('Failed to load vehicle');
      }
    } catch (e) {
      throw ServerException('Server error: $e');
    }
  }

  @override
  Future<List<VehicleModel>> searchVehicles(String query) async {
    try {
      final headers = await ApiService.getHeaders(auth: false);
      final response = await client.get(
        Uri.parse('${ApiService.baseUrl}${ApiConstants.searchEndpoint}?q=$query&type=vehicles'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        List<dynamic> vehiclesData = [];
        if (data is List) {
          vehiclesData = data;
        } else if (data is Map && data['data'] != null) {
          vehiclesData = data['data'];
        }

        return vehiclesData
            .map((json) => VehicleModel.fromJson(json))
            .toList();
      } else {
        throw ServerException('Failed to search vehicles');
      }
    } catch (e) {
      throw ServerException('Server error: $e');
    }
  }
}
