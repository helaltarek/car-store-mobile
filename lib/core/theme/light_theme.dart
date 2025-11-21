import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Primary Colors
  static const Color primaryDark = Color(0xFF1A1A1A);
  static const Color primaryCharcoal = Color(0xFF2D2D2D);

  // Accent Colors
  static const Color accentYellow = Color(0xFFFFD700);
  static const Color accentRed = Color(0xFFE74C3C);

  // Text Colors
  static const Color textLight = Color(0xFFFFFFFF);
  static const Color textDark = Color(0xFF1A1A1A);

  // Secondary Colors
  static const Color secondarySilver = Color(0xFFB0B0B0);
  static const Color secondaryGray = Color(0xFF808080);

  // Background Colors
  static const Color backgroundLight = Color(0xFFF8F9FA);
  static const Color backgroundDark = Color(0xFF121212);

  // Glass Effect
  static const Color glassBorder = Color(0x33FFFFFF);
}

class AppDimensions {
  // Spacing
  static const double spacing4 = 4.0;
  static const double spacing8 = 8.0;
  static const double spacing12 = 12.0;
  static const double spacing16 = 16.0;
  static const double spacing20 = 20.0;
  static const double spacing24 = 24.0;
  static const double spacing32 = 32.0;
  static const double spacing40 = 40.0;
  static const double spacing48 = 48.0;
  static const double spacing64 = 64.0;

  // Border Radius
  static const double radius8 = 8.0;
  static const double radius12 = 12.0;
  static const double radius16 = 16.0;
  static const double radius20 = 20.0;

  // Button Heights
  static const double buttonHeight = 50.0;
  static const double iconButtonSize = 48.0;

  // Font Sizes
  static const double fontSize12 = 12.0;
  static const double fontSize14 = 14.0;
  static const double fontSize16 = 16.0;
  static const double fontSize18 = 18.0;
  static const double fontSize20 = 20.0;
  static const double fontSize24 = 24.0;
  static const double fontSize28 = 28.0;
  static const double fontSize32 = 32.0;
}

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: AppColors.primaryDark,
    scaffoldBackgroundColor: AppColors.backgroundLight,

    // Color Scheme
    colorScheme: const ColorScheme.light(
      primary: AppColors.primaryDark,
      secondary: AppColors.accentYellow,
      surface: AppColors.backgroundLight,
      error: AppColors.accentRed,
      onPrimary: AppColors.textLight,
      onSecondary: AppColors.primaryDark,
      onSurface: AppColors.textDark,
      onError: AppColors.textLight,
    ),

    // AppBar Theme
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.primaryDark,
      foregroundColor: AppColors.textLight,
      elevation: 0,
      centerTitle: true,
    ),

    // Text Theme
    textTheme: TextTheme(
      displayLarge: GoogleFonts.tajawal(
        fontSize: AppDimensions.fontSize32,
        fontWeight: FontWeight.bold,
        color: AppColors.textDark,
      ),
      displayMedium: GoogleFonts.tajawal(
        fontSize: AppDimensions.fontSize28,
        fontWeight: FontWeight.w600,
        color: AppColors.textDark,
      ),
      displaySmall: GoogleFonts.tajawal(
        fontSize: AppDimensions.fontSize24,
        fontWeight: FontWeight.w600,
        color: AppColors.textDark,
      ),
      headlineMedium: GoogleFonts.tajawal(
        fontSize: AppDimensions.fontSize20,
        fontWeight: FontWeight.w600,
        color: AppColors.textDark,
      ),
      headlineSmall: GoogleFonts.tajawal(
        fontSize: AppDimensions.fontSize18,
        fontWeight: FontWeight.w600,
        color: AppColors.textDark,
      ),
      titleLarge: GoogleFonts.tajawal(
        fontSize: AppDimensions.fontSize16,
        fontWeight: FontWeight.w600,
        color: AppColors.textDark,
      ),
      bodyLarge: GoogleFonts.inter(
        fontSize: AppDimensions.fontSize16,
        fontWeight: FontWeight.normal,
        color: AppColors.textDark,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: AppDimensions.fontSize14,
        fontWeight: FontWeight.normal,
        color: AppColors.textDark,
      ),
      labelLarge: GoogleFonts.inter(
        fontSize: AppDimensions.fontSize14,
        fontWeight: FontWeight.w500,
        color: AppColors.textDark,
      ),
    ),

    // Input Decoration Theme
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.backgroundLight,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
        borderSide: const BorderSide(color: AppColors.secondarySilver),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
        borderSide: const BorderSide(color: AppColors.secondarySilver),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
        borderSide: const BorderSide(color: AppColors.accentYellow, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
        borderSide: const BorderSide(color: AppColors.accentRed),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
        borderSide: const BorderSide(color: AppColors.accentRed, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.spacing16,
        vertical: AppDimensions.spacing16,
      ),
    ),

    // Elevated Button Theme
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.accentYellow,
        foregroundColor: AppColors.primaryDark,
        minimumSize: const Size(double.infinity, AppDimensions.buttonHeight),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radius12),
        ),
        textStyle: const TextStyle(
          fontSize: AppDimensions.fontSize16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),

    // Card Theme
    cardTheme: CardThemeData(
      color: AppColors.backgroundLight,
      elevation: 4,
      shadowColor: AppColors.secondaryGray.withOpacity(0.2),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
      ),
    ),
  );
}
