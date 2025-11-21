import 'dart:math';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../utils/constants.dart';

class Helpers {
  // Currency formatting
  static String formatCurrency(double amount) {
    final formatter = NumberFormat.currency(symbol: '\$', decimalDigits: 2);
    return formatter.format(amount);
  }

  // Date formatting
  static String formatDate(DateTime date) {
    return DateFormat('MMM dd, yyyy').format(date);
  }

  static String formatDateTime(DateTime dateTime) {
    return DateFormat('MMM dd, yyyy hh:mm a').format(dateTime);
  }

  static String formatTime(DateTime time) {
    return DateFormat('hh:mm a').format(time);
  }

  // Duration formatting
  static String formatDuration(Duration duration) {
    if (duration.inHours > 0) {
      final hours = duration.inHours;
      final minutes = duration.inMinutes.remainder(60);
      if (minutes > 0) {
        return '${hours}h ${minutes}m';
      }
      return '${hours}h';
    } else {
      return '${duration.inMinutes}m';
    }
  }

  // Rating formatting
  static String formatRating(double rating) {
    return rating.toStringAsFixed(1);
  }

  // Phone number formatting
  static String formatPhoneNumber(String phoneNumber) {
    // Remove all non-digit characters
    final digitsOnly = phoneNumber.replaceAll(RegExp(r'\D'), '');

    // Format as (XXX) XXX-XXXX
    if (digitsOnly.length == 10) {
      return '(${digitsOnly.substring(0, 3)}) ${digitsOnly.substring(3, 6)}-${digitsOnly.substring(6)}';
    }

    return phoneNumber; // Return original if not 10 digits
  }

  // Email validation
  static bool isValidEmail(String email) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email);
  }

  // Phone validation
  static bool isValidPhoneNumber(String phone) {
    final phoneRegex = RegExp(r'^\+?[\d\s\-\(\)]{10,}$');
    return phoneRegex.hasMatch(phone);
  }

  // Password strength validation
  static bool isValidPassword(String password) {
    // At least 8 characters, 1 uppercase, 1 lowercase, 1 number
    final passwordRegex =
        RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)[a-zA-Z\d@$!%*?&]{8,}$');
    return passwordRegex.hasMatch(password);
  }

  // String utilities
  static String capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1).toLowerCase();
  }

  static String titleCase(String text) {
    if (text.isEmpty) return text;
    return text.split(' ').map(capitalize).join(' ');
  }

  static String truncate(String text, int maxLength) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}...';
  }

  // Color utilities
  static Color getRatingColor(double rating) {
    if (rating >= 4.5) return AppColors.success;
    if (rating >= 4.0) return AppColors.warning;
    return AppColors.error;
  }

  static Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'delivered':
      case 'completed':
        return AppColors.success;
      case 'processing':
      case 'pending':
        return AppColors.warning;
      case 'cancelled':
      case 'failed':
        return AppColors.error;
      default:
        return AppColors.info;
    }
  }

  // Business hours utilities
  static bool isBusinessOpen(Map<String, dynamic> businessHours) {
    final now = DateTime.now();
    final dayName = DateFormat('EEEE').format(now).toLowerCase();

    final todayHours = businessHours[dayName];
    if (todayHours == null || todayHours == 'closed') return false;

    if (todayHours is Map) {
      final openTime = _parseTime(todayHours['open'] as String);
      final closeTime = _parseTime(todayHours['close'] as String);

      final currentTime = TimeOfDay.fromDateTime(now);
      return _isTimeBetween(currentTime, openTime, closeTime);
    }

    return false;
  }

  static String getBusinessHoursDisplay(Map<String, dynamic> businessHours) {
    final now = DateTime.now();
    final dayName = DateFormat('EEEE').format(now).toLowerCase();

    final todayHours = businessHours[dayName];
    if (todayHours == null || todayHours == 'closed') return 'Closed today';

    if (todayHours is Map) {
      final openTime = todayHours['open'] as String;
      final closeTime = todayHours['close'] as String;
      return '$openTime - $closeTime';
    }

    return 'Hours not available';
  }

  static TimeOfDay _parseTime(String timeString) {
    final parts = timeString.split(':');
    return TimeOfDay(hour: int.parse(parts[0]), minute: int.parse(parts[1]));
  }

  static bool _isTimeBetween(
      TimeOfDay current, TimeOfDay start, TimeOfDay end) {
    final currentMinutes = current.hour * 60 + current.minute;
    final startMinutes = start.hour * 60 + start.minute;
    final endMinutes = end.hour * 60 + end.minute;

    return currentMinutes >= startMinutes && currentMinutes <= endMinutes;
  }

  // Distance calculation (Haversine formula)
  static double calculateDistance(
      double lat1, double lon1, double lat2, double lon2) {
    const double earthRadius = 6371; // Earth's radius in kilometers

    final double dLat = _degreesToRadians(lat2 - lat1);
    final double dLon = _degreesToRadians(lon2 - lon1);

    final double a = sin(dLat / 2) * sin(dLat / 2) +
        cos(lat1) * cos(lat2) * sin(dLon / 2) * sin(dLon / 2);

    final double c = 2 * atan2(sqrt(1 - a), sqrt(a));
    return earthRadius * c;
  }

  static double _degreesToRadians(double degrees) {
    return degrees * pi / 180;
  }

  // Image utilities
  static String getImageUrl(String? url,
      {String placeholder =
          'https://via.placeholder.com/400x300?text=No+Image'}) {
    return url?.isNotEmpty == true ? url! : placeholder;
  }

  // Search utilities
  static bool matchesSearch(String text, String query) {
    return text.toLowerCase().contains(query.toLowerCase());
  }

  // Sorting utilities
  static int compareByName(dynamic a, dynamic b) {
    final nameA = _getName(a);
    final nameB = _getName(b);
    return nameA.compareTo(nameB);
  }

  static int compareByPrice(dynamic a, dynamic b) {
    final priceA = _getPrice(a);
    final priceB = _getPrice(b);
    return priceA.compareTo(priceB);
  }

  static int compareByRating(dynamic a, dynamic b) {
    final ratingA = _getRating(a);
    final ratingB = _getRating(b);
    return ratingB.compareTo(ratingA); // Higher rating first
  }

  static int compareByDate(dynamic a, dynamic b) {
    final dateA = _getDate(a);
    final dateB = _getDate(b);
    return dateB.compareTo(dateA); // Newest first
  }

  static String _getName(dynamic item) {
    if (item is Map) return item['name'] ?? '';
    return item.toString();
  }

  static double _getPrice(dynamic item) {
    if (item is Map) return item['price'] ?? 0.0;
    return 0.0;
  }

  static double _getRating(dynamic item) {
    if (item is Map) return item['rating'] ?? 0.0;
    return 0.0;
  }

  static DateTime _getDate(dynamic item) {
    if (item is Map && item['createdAt'] is DateTime) return item['createdAt'];
    return DateTime.now();
  }

  // Error handling
  static String getErrorMessage(dynamic error) {
    if (error is String) return error;
    if (error is Exception) return error.toString();
    return 'An unexpected error occurred';
  }

  // Validation helpers
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) return 'Email is required';
    if (!isValidEmail(value)) return 'Please enter a valid email';
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Password is required';
    if (value.length < 8) return 'Password must be at least 8 characters';
    if (!isValidPassword(value))
      return 'Password must contain uppercase, lowercase, and number';
    return null;
  }

  static String? validatePhone(String? value) {
    if (value == null || value.isEmpty) return 'Phone number is required';
    if (!isValidPhoneNumber(value)) return 'Please enter a valid phone number';
    return null;
  }

  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.isEmpty) return '$fieldName is required';
    return null;
  }

  // Snackbar utilities
  static void showSnackBar(BuildContext context, String message,
      {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? AppColors.error : AppColors.success,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  // Dialog utilities
  static Future<bool> showConfirmationDialog(
    BuildContext context, {
    required String title,
    required String message,
    String confirmText = 'Confirm',
    String cancelText = 'Cancel',
  }) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(cancelText),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(confirmText),
          ),
        ],
      ),
    );

    return result ?? false;
  }
}
