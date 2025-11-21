import 'package:flutter/material.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/helpers.dart';
import '../../../../injection.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/register_usecase.dart';
import '../../data/datasources/auth_local_data_source.dart';
import '../../data/models/user_model.dart';
import '../../../bottom navigation bar/presentation/screens/dashboard_screen.dart';

enum AuthState { initial, loading, authenticated, unauthenticated, error }

class AuthProvider extends ChangeNotifier {
  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;

  AuthProvider({
    required this.loginUseCase,
    required this.registerUseCase,
  });

  AuthState _state = AuthState.initial;
  AuthState get state => _state;

  UserEntity? _user;
  UserEntity? get user => _user;
  UserEntity? get currentUser => _user;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;
  String? get error => _errorMessage;

  String? _token;
  String? get token => _token;

  bool get isLoading => _state == AuthState.loading;
  bool get isLoggedIn => _state == AuthState.authenticated;

  // Login
  Future<void> login({
    required String email,
    required String password,
    required BuildContext context,
  }) async {
    _setState(AuthState.loading);
    _clearError();

    final result = await loginUseCase(
      email: email,
      password: password,
    );

    result.fold(
      (failure) {
        _setState(AuthState.error);
        _setError(_mapFailureToMessage(failure));
        Helpers.showSnackBar(context, _errorMessage!, isError: true);
      },
      (data) {
        _user = UserEntity(
          id: data['data']['user']['id'],
          email: data['data']['user']['email'],
          firstName: data['data']['user']['first_name'],
          lastName: data['data']['user']['last_name'],
          phoneNumber: data['data']['user']['phone_number'],
          role: data['data']['user']['role'],
          isVerified: data['data']['user']['is_verified'] ?? false,
          isActive: data['data']['user']['is_active'] ?? true,
        );
        _token = data['data']['token'];
        // Cache the token
        final authLocalDataSource = sl<AuthLocalDataSource>();
        authLocalDataSource.cacheToken(_token!);
        _setState(AuthState.authenticated);
        Helpers.showSnackBar(context, 'Login successful');

        // Navigate to appropriate dashboard based on role
        if (context.mounted) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => const DashboardScreen()),
          );
        }
      },
    );
  }

  // Register
  Future<void> register({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String phoneNumber,
    required String role,
    required BuildContext context,
  }) async {
    _setState(AuthState.loading);
    _clearError();

    final result = await registerUseCase(
      email: email,
      password: password,
      firstName: firstName,
      lastName: lastName,
      phoneNumber: phoneNumber,
      role: role,
    );

    result.fold(
      (failure) {
        _setState(AuthState.error);
        _setError(_mapFailureToMessage(failure));
        Helpers.showSnackBar(context, _errorMessage!, isError: true);
      },
      (data) {
        _user = UserEntity(
          id: data['data']['user']['id'],
          email: data['data']['user']['email'],
          firstName: data['data']['user']['first_name'],
          lastName: data['data']['user']['last_name'],
          phoneNumber: data['data']['user']['phone_number'],
          role: data['data']['user']['role'],
          isVerified: data['data']['user']['is_verified'] ?? false,
          isActive: data['data']['user']['is_active'] ?? true,
        );
        _token = data['data']['token'];

        // Cache the user and token
        final authLocalDataSource = sl<AuthLocalDataSource>();
        authLocalDataSource.cacheToken(_token!);
        authLocalDataSource.cacheUser(UserModel(
          id: _user!.id,
          email: _user!.email,
          firstName: _user!.firstName,
          lastName: _user!.lastName,
          phoneNumber: _user!.phoneNumber,
          role: _user!.role,
          isVerified: _user!.isVerified,
          isActive: _user!.isActive,
        ));

        _setState(AuthState.authenticated);
        Helpers.showSnackBar(context, 'Registration successful');

        // Navigate to dashboard after successful registration
        if (context.mounted) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => const DashboardScreen()),
          );
        }
      },
    );
  }

  // Logout
  void logout() {
    _user = null;
    _token = null;
    _setState(AuthState.unauthenticated);
    _clearError();
  }

  // Initialize auth state from stored token
  Future<void> initializeAuth() async {
    try {
      final authLocalDataSource = sl<AuthLocalDataSource>();
      final token = await authLocalDataSource.getCachedToken();
      final userModel = await authLocalDataSource.getCachedUser();

      if (token != null && token.isNotEmpty) {
        // Token exists, validate it and restore user state
        _token = token;
        if (userModel != null) {
          _user = UserEntity(
            id: userModel.id,
            email: userModel.email,
            firstName: userModel.firstName,
            lastName: userModel.lastName,
            phoneNumber: userModel.phoneNumber,
            role: userModel.role,
            isVerified: userModel.isVerified,
            isActive: userModel.isActive,
          );
        }
        _setState(AuthState.authenticated);
      } else {
        _setState(AuthState.unauthenticated);
      }
    } catch (e) {
      // If error reading cache, assume unauthenticated
      _setState(AuthState.unauthenticated);
    }
  }

  // Check auth status
  Future<void> checkAuthStatus() async {
    // This would typically check with the repository
    // For now, just check if we have a cached user
    if (_user != null) {
      _setState(AuthState.authenticated);
    } else {
      _setState(AuthState.unauthenticated);
    }
  }

  // Check if user is admin
  bool get isAdmin => _user?.isAdmin ?? false;

  // Check if user is trader
  bool get isTrader => _user?.isTrader ?? false;

  // Check if user is store
  bool get isStore => _user?.isStore ?? false;

  // Check if user is company
  bool get isCompany => _user?.isCompany ?? false;

  // Check if user is customer
  bool get isCustomer => _user?.isCustomer ?? false;

  // Get user role
  String get userRole => _user?.role ?? '';

  // Private methods
  void _setState(AuthState state) {
    _state = state;
    notifyListeners();
  }

  void _setError(String message) {
    _errorMessage = message;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
  }

  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case ServerFailure:
        return 'Server error occurred';
      case NetworkFailure:
        return 'Network error occurred';
      case AuthenticationFailure:
        return 'Invalid credentials';
      case ValidationFailure:
        return failure.message;
      case CacheFailure:
        return 'Cache error occurred';
      default:
        return 'An unexpected error occurred';
    }
  }
}
