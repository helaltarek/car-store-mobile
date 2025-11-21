import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/user_entity.dart';

abstract class AuthRepository {
  // Login user
  Future<Either<Failure, Map<String, dynamic>>> login({
    required String email,
    required String password,
  });

  // Register user
  Future<Either<Failure, Map<String, dynamic>>> register({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String phoneNumber,
    required String role,
  });

  // Logout user
  Future<Either<Failure, void>> logout();

  // Get current user profile
  Future<Either<Failure, UserEntity>> getProfile();

  // Update user profile
  Future<Either<Failure, UserEntity>> updateProfile({
    String? firstName,
    String? lastName,
    String? phoneNumber,
    String? profileImageUrl,
  });

  // Check authentication status
  Future<Either<Failure, UserEntity>> checkAuth();

  // Cache user data locally
  Future<Either<Failure, void>> cacheUser(UserEntity user);

  // Get cached user data
  Future<Either<Failure, UserEntity>> getCachedUser();

  // Clear cached user data
  Future<Either<Failure, void>> clearCache();

  // Check if user is authenticated
  Future<bool> isAuthenticated();
}
