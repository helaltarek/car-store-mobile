import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:get_it/get_it.dart';
import '../../features/auth/presentation/provider/auth_provider.dart';

class AuthService {
  static final GetIt _getIt = GetIt.instance;

  static void handleAuthenticationError(BuildContext context) {
    try {
      // Get the AuthProvider and logout
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      authProvider.logout();

      // Optionally show a snackbar
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('جلسة الدخول منتهية الصلاحية، يرجى تسجيل الدخول مرة أخرى'),
          duration: Duration(seconds: 3),
        ),
      );
    } catch (e) {
      // Fallback - try to get from service locator
      try {
        final authProvider = _getIt<AuthProvider>();
        authProvider.logout();
      } catch (e) {
        // Last resort - if we can't access AuthProvider, print error
        debugPrint('Could not logout: $e');
      }
    }
  }

  static void logoutUser(BuildContext context) {
    try {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      authProvider.logout();
    } catch (e) {
      try {
        final authProvider = _getIt<AuthProvider>();
        authProvider.logout();
      } catch (e) {
        debugPrint('Could not logout: $e');
      }
    }
  }
}
