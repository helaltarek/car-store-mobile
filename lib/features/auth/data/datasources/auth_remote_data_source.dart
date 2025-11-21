import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<Map<String, dynamic>> login(String email, String password);
  Future<Map<String, dynamic>> register(
    String email,
    String password,
    String firstName,
    String lastName,
    String phoneNumber,
    String role,
  );
  Future<void> logout();
  Future<UserModel> getProfile();
  Future<UserModel> updateProfile(Map<String, dynamic> data);
  Future<UserModel> checkAuth();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiClient client;

  AuthRemoteDataSourceImpl({required this.client});

  @override
  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final response = await client.post(
        '/auth/login',
        {
          'email': email,
          'password': password,
        },
      );
      return response;
    } catch (e) {
      throw ServerException('Login failed: ${e.toString()}');
    }
  }

  @override
  Future<Map<String, dynamic>> register(
    String email,
    String password,
    String firstName,
    String lastName,
    String phoneNumber,
    String role,
  ) async {
    try {
      final response = await client.post(
        '/auth/register',
        {
          'email': email,
          'password': password,
          'first_name': firstName,
          'last_name': lastName,
          'phone_number': phoneNumber,
          'role': role,
        },
      );
      return response;
    } catch (e) {
      throw ServerException('Registration failed: ${e.toString()}');
    }
  }

  @override
  Future<void> logout() async {
    try {
      await client.post('/auth/logout', {});
    } catch (e) {
      throw ServerException('Logout failed: ${e.toString()}');
    }
  }

  @override
  Future<UserModel> getProfile() async {
    try {
      final response = await client.get('/auth/profile');
      return UserModel.fromJson(response['data']);
    } catch (e) {
      throw ServerException('Failed to get profile: ${e.toString()}');
    }
  }

  @override
  Future<UserModel> updateProfile(Map<String, dynamic> data) async {
    try {
      final response = await client.put('/auth/profile', data);
      return UserModel.fromJson(response['data']);
    } catch (e) {
      throw ServerException('Failed to update profile: ${e.toString()}');
    }
  }

  @override
  Future<UserModel> checkAuth() async {
    try {
      final response = await client.get('/auth/check');
      return UserModel.fromJson(response['data']);
    } catch (e) {
      throw ServerException('Authentication check failed: ${e.toString()}');
    }
  }
}
