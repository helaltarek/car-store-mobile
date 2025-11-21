import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DarkAppColors {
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

class DarkAppDimensions {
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

class DarkAppTheme {
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    primaryColor: DarkAppColors.primaryDark,
    scaffoldBackgroundColor: DarkAppColors.backgroundDark,

    // Color Scheme
    colorScheme: const ColorScheme.dark(
      primary: DarkAppColors.accentYellow,
      secondary: DarkAppColors.primaryCharcoal,
      surface: DarkAppColors.primaryDark,
      error: DarkAppColors.accentRed,
      onPrimary: DarkAppColors.primaryDark,
      onSecondary: DarkAppColors.textLight,
      onSurface: DarkAppColors.textLight,
      onError: DarkAppColors.textLight,
    ),

    // AppBar Theme
    appBarTheme: const AppBarTheme(
      backgroundColor: DarkAppColors.primaryDark,
      foregroundColor: DarkAppColors.textLight,
      elevation: 0,
      centerTitle: true,
    ),

    // Text Theme
    textTheme: TextTheme(
      displayLarge: GoogleFonts.tajawal(
        fontSize: DarkAppDimensions.fontSize32,
        fontWeight: FontWeight.bold,
        color: DarkAppColors.textLight,
      ),
      displayMedium: GoogleFonts.tajawal(
        fontSize: DarkAppDimensions.fontSize28,
        fontWeight: FontWeight.w600,
        color: DarkAppColors.textLight,
      ),
      displaySmall: GoogleFonts.tajawal(
        fontSize: DarkAppDimensions.fontSize24,
        fontWeight: FontWeight.w600,
        color: DarkAppColors.textLight,
      ),
      headlineMedium: GoogleFonts.tajawal(
        fontSize: DarkAppDimensions.fontSize20,
        fontWeight: FontWeight.w600,
        color: DarkAppColors.textLight,
      ),
      headlineSmall: GoogleFonts.tajawal(
        fontSize: DarkAppDimensions.fontSize18,
        fontWeight: FontWeight.w600,
        color: DarkAppColors.textLight,
      ),
      titleLarge: GoogleFonts.tajawal(
        fontSize: DarkAppDimensions.fontSize16,
        fontWeight: FontWeight.w600,
        color: DarkAppColors.textLight,
      ),
      bodyLarge: GoogleFonts.inter(
        fontSize: DarkAppDimensions.fontSize16,
        fontWeight: FontWeight.normal,
        color: DarkAppColors.textLight,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: DarkAppDimensions.fontSize14,
        fontWeight: FontWeight.normal,
        color: DarkAppColors.textLight,
      ),
      labelLarge: GoogleFonts.inter(
        fontSize: DarkAppDimensions.fontSize14,
        fontWeight: FontWeight.w500,
        color: DarkAppColors.textLight,
      ),
    ),

    // Input Decoration Theme
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: DarkAppColors.primaryCharcoal,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(DarkAppDimensions.radius12),
        borderSide: const BorderSide(color: DarkAppColors.secondarySilver),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(DarkAppDimensions.radius12),
        borderSide: const BorderSide(color: DarkAppColors.secondarySilver),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(DarkAppDimensions.radius12),
        borderSide:
            const BorderSide(color: DarkAppColors.accentYellow, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(DarkAppDimensions.radius12),
        borderSide: const BorderSide(color: DarkAppColors.accentRed),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(DarkAppDimensions.radius12),
        borderSide: const BorderSide(color: DarkAppColors.accentRed, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: DarkAppDimensions.spacing16,
        vertical: DarkAppDimensions.spacing16,
      ),
    ),

    // Elevated Button Theme
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: DarkAppColors.accentYellow,
        foregroundColor: DarkAppColors.primaryDark,
        minimumSize:
            const Size(double.infinity, DarkAppDimensions.buttonHeight),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DarkAppDimensions.radius12),
        ),
        textStyle: const TextStyle(
          fontSize: DarkAppDimensions.fontSize16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),

    // Card Theme
    cardTheme: CardThemeData(
      color: DarkAppColors.primaryCharcoal,
      elevation: 4,
      shadowColor: DarkAppColors.secondaryGray.withOpacity(0.2),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DarkAppDimensions.radius12),
      ),
    ),
  );
}
