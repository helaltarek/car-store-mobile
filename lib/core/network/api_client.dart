import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import '../constants/api_constants.dart';
import '../errors/exceptions.dart';

class ApiClient {
  final http.Client client;
  final Future<String?> Function()? getToken;

  ApiClient({required this.client, this.getToken});

  Future<Map<String, dynamic>> post(
    String endpoint,
    Map<String, dynamic> data, {
    Map<String, String>? headers,
  }) async {
    final startTime = DateTime.now();
    final url = Uri.parse('${ApiConstants.baseUrl}$endpoint');
    log('🚀 Starting POST request to: $url');
    try {
      final token = getToken != null ? await getToken!() : null;
      final authHeaders =
          token != null ? {'Authorization': 'Bearer $token'} : {};

      final response = await client
          .post(
            url,
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
              ...authHeaders,
              ...?headers,
            },
            body: json.encode(data),
          )
          .timeout(ApiConstants.timeout);

      final endTime = DateTime.now();
      final duration = endTime.difference(startTime);
      log('📥 Response received: ${response.statusCode}');
      log('⏱️  Request completed in: ${duration.inMilliseconds}ms');

      return _handleResponse(response);
    } on TimeoutException catch (e) {
      final endTime = DateTime.now();
      final duration = endTime.difference(startTime);
      log('❌ Request timeout after: ${duration.inMilliseconds}ms');
      throw NetworkException('Request timeout: ${e.toString()}');
    } on AuthenticationException {
      // Let AuthenticationException bubble up without wrapping
      rethrow;
    } on ValidationException {
      // Let ValidationException bubble up without wrapping
      rethrow;
    } on ServerException {
      // Let ServerException bubble up without wrapping
      rethrow;
    } catch (e) {
      final endTime = DateTime.now();
      final duration = endTime.difference(startTime);
      log('❌ Request failed after: ${duration.inMilliseconds}ms');
      throw NetworkException('Network error: ${e.toString()}');
    }
  }

  Future<Map<String, dynamic>> get(
    String endpoint, {
    Map<String, String>? headers,
    Map<String, String>? queryParameters,
  }) async {
    final startTime = DateTime.now();
    final uri = Uri.parse('${ApiConstants.baseUrl}$endpoint');
    final url = queryParameters != null
        ? uri.replace(queryParameters: queryParameters)
        : uri;
    log('🚀 Starting GET request to: $url');
    try {
      final token = getToken != null ? await getToken!() : null;
      final authHeaders =
          token != null ? {'Authorization': 'Bearer $token'} : {};

      final response = await client.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          ...authHeaders,
          ...?headers,
        },
      ).timeout(ApiConstants.timeout);

      final endTime = DateTime.now();
      final duration = endTime.difference(startTime);
      log('📥 Response received: ${response.statusCode}');
      log('⏱️  Request completed in: ${duration.inMilliseconds}ms');

      return _handleResponse(response);
    } on TimeoutException catch (e) {
      final endTime = DateTime.now();
      final duration = endTime.difference(startTime);
      log('❌ Request timeout after: ${duration.inMilliseconds}ms');
      throw NetworkException('Request timeout: ${e.toString()}');
    } on AuthenticationException {
      // Let AuthenticationException bubble up without wrapping
      rethrow;
    } on ValidationException {
      // Let ValidationException bubble up without wrapping
      rethrow;
    } on ServerException {
      // Let ServerException bubble up without wrapping
      rethrow;
    } catch (e) {
      final endTime = DateTime.now();
      final duration = endTime.difference(startTime);
      log('❌ Request failed after: ${duration.inMilliseconds}ms');
      throw NetworkException('Network error: ${e.toString()}');
    }
  }

  Future<Map<String, dynamic>> put(
    String endpoint,
    Map<String, dynamic> data, {
    Map<String, String>? headers,
  }) async {
    final startTime = DateTime.now();
    final url = Uri.parse('${ApiConstants.baseUrl}$endpoint');
    log('🚀 Starting PUT request to: $url');
    try {
      final token = getToken != null ? await getToken!() : null;
      final authHeaders =
          token != null ? {'Authorization': 'Bearer $token'} : {};

      final response = await client
          .put(
            url,
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
              ...authHeaders,
              ...?headers,
            },
            body: json.encode(data),
          )
          .timeout(ApiConstants.timeout);

      final endTime = DateTime.now();
      final duration = endTime.difference(startTime);
      log('📥 Response received: ${response.statusCode}');
      log('⏱️  Request completed in: ${duration.inMilliseconds}ms');

      return _handleResponse(response);
    } on TimeoutException catch (e) {
      final endTime = DateTime.now();
      final duration = endTime.difference(startTime);
      log('❌ Request timeout after: ${duration.inMilliseconds}ms');
      throw NetworkException('Request timeout: ${e.toString()}');
    } on AuthenticationException {
      // Let AuthenticationException bubble up without wrapping
      rethrow;
    } on ValidationException {
      // Let ValidationException bubble up without wrapping
      rethrow;
    } on ServerException {
      // Let ServerException bubble up without wrapping
      rethrow;
    } catch (e) {
      final endTime = DateTime.now();
      final duration = endTime.difference(startTime);
      log('❌ Request failed after: ${duration.inMilliseconds}ms');
      throw NetworkException('Network error: ${e.toString()}');
    }
  }

  Future<Map<String, dynamic>> delete(
    String endpoint, {
    Map<String, String>? headers,
  }) async {
    final startTime = DateTime.now();
    final url = Uri.parse('${ApiConstants.baseUrl}$endpoint');
    log('🚀 Starting DELETE request to: $url');
    try {
      final token = getToken != null ? await getToken!() : null;
      final authHeaders =
          token != null ? {'Authorization': 'Bearer $token'} : {};

      final response = await client.delete(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          ...authHeaders,
          ...?headers,
        },
      ).timeout(ApiConstants.timeout);

      final endTime = DateTime.now();
      final duration = endTime.difference(startTime);
      log('📥 Response received: ${response.statusCode}');
      log('⏱️  Request completed in: ${duration.inMilliseconds}ms');

      return _handleResponse(response);
    } on TimeoutException catch (e) {
      final endTime = DateTime.now();
      final duration = endTime.difference(startTime);
      log('❌ Request timeout after: ${duration.inMilliseconds}ms');
      throw NetworkException('Request timeout: ${e.toString()}');
    } on AuthenticationException {
      // Let AuthenticationException bubble up without wrapping
      rethrow;
    } on ValidationException {
      // Let ValidationException bubble up without wrapping
      rethrow;
    } on ServerException {
      // Let ServerException bubble up without wrapping
      rethrow;
    } catch (e) {
      final endTime = DateTime.now();
      final duration = endTime.difference(startTime);
      log('❌ Request failed after: ${duration.inMilliseconds}ms');
      throw NetworkException('Network error: ${e.toString()}');
    }
  }

  Future<Map<String, dynamic>> patch(
    String endpoint,
    Map<String, dynamic> data, {
    Map<String, String>? headers,
  }) async {
    final startTime = DateTime.now();
    final url = Uri.parse('${ApiConstants.baseUrl}$endpoint');
    log('🚀 Starting PATCH request to: $url');
    try {
      final token = getToken != null ? await getToken!() : null;
      final authHeaders =
          token != null ? {'Authorization': 'Bearer $token'} : {};

      final response = await client
          .patch(
            url,
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
              ...authHeaders,
              ...?headers,
            },
            body: json.encode(data),
          )
          .timeout(ApiConstants.timeout);

      final endTime = DateTime.now();
      final duration = endTime.difference(startTime);
      log('📥 Response received: ${response.statusCode}');
      log('⏱️  Request completed in: ${duration.inMilliseconds}ms');

      return _handleResponse(response);
    } on TimeoutException catch (e) {
      final endTime = DateTime.now();
      final duration = endTime.difference(startTime);
      log('❌ Request timeout after: ${duration.inMilliseconds}ms');
      throw NetworkException('Request timeout: ${e.toString()}');
    } on AuthenticationException {
      // Let AuthenticationException bubble up without wrapping
      rethrow;
    } on ValidationException {
      // Let ValidationException bubble up without wrapping
      rethrow;
    } on ServerException {
      // Let ServerException bubble up without wrapping
      rethrow;
    } catch (e) {
      final endTime = DateTime.now();
      final duration = endTime.difference(startTime);
      log('❌ Request failed after: ${duration.inMilliseconds}ms');
      throw NetworkException('Network error: ${e.toString()}');
    }
  }

  Map<String, dynamic> _handleResponse(http.Response response) {
    final data = json.decode(response.body);

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return data;
    } else if (response.statusCode == 401) {
      throw AuthenticationException(data['message'] ?? 'Unauthorized');
    } else if (response.statusCode == 422) {
      throw ValidationException(data['message'] ?? 'Validation error');
    } else {
      throw ServerException(data['message'] ?? 'Server error');
    }
  }
}
