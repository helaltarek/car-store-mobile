import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: AppColors.primaryDark,
      scaffoldBackgroundColor: AppColors.backgroundLight,
      colorScheme: const ColorScheme.light(
        primary: AppColors.primaryDark,
        secondary: AppColors.secondarySilver,
        surface: AppColors.backgroundLight,
        background: AppColors.backgroundLight,
        error: AppColors.error,
        onPrimary: AppColors.textLight,
        onSecondary: AppColors.textPrimary,
        onSurface: AppColors.textPrimary,
        onBackground: AppColors.textPrimary,
        onError: AppColors.textLight,
      ),

      // Typography
      textTheme: GoogleFonts.interTextTheme().copyWith(
        displayLarge: GoogleFonts.inter(
          fontSize: AppDimensions.font48,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
          height: 1.2,
        ),
        displayMedium: GoogleFonts.inter(
          fontSize: AppDimensions.font36,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
          height: 1.25,
        ),
        displaySmall: GoogleFonts.inter(
          fontSize: AppDimensions.font28,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
          height: 1.3,
        ),
        headlineLarge: GoogleFonts.inter(
          fontSize: AppDimensions.font32,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
          height: 1.3,
        ),
        headlineMedium: GoogleFonts.inter(
          fontSize: AppDimensions.font24,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
          height: 1.35,
        ),
        headlineSmall: GoogleFonts.inter(
          fontSize: AppDimensions.font20,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
          height: 1.4,
        ),
        titleLarge: GoogleFonts.inter(
          fontSize: AppDimensions.font18,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
          height: 1.4,
        ),
        titleMedium: GoogleFonts.inter(
          fontSize: AppDimensions.font16,
          fontWeight: FontWeight.w500,
          color: AppColors.textPrimary,
          height: 1.45,
        ),
        titleSmall: GoogleFonts.inter(
          fontSize: AppDimensions.font14,
          fontWeight: FontWeight.w500,
          color: AppColors.textPrimary,
          height: 1.5,
        ),
        bodyLarge: GoogleFonts.inter(
          fontSize: AppDimensions.font16,
          fontWeight: FontWeight.w400,
          color: AppColors.textPrimary,
          height: 1.5,
        ),
        bodyMedium: GoogleFonts.inter(
          fontSize: AppDimensions.font14,
          fontWeight: FontWeight.w400,
          color: AppColors.textPrimary,
          height: 1.5,
        ),
        bodySmall: GoogleFonts.inter(
          fontSize: AppDimensions.font12,
          fontWeight: FontWeight.w400,
          color: AppColors.textPrimary,
          height: 1.5,
        ),
        labelLarge: GoogleFonts.inter(
          fontSize: AppDimensions.font14,
          fontWeight: FontWeight.w500,
          color: AppColors.textPrimary,
          height: 1.5,
        ),
        labelMedium: GoogleFonts.inter(
          fontSize: AppDimensions.font12,
          fontWeight: FontWeight.w500,
          color: AppColors.textPrimary,
          height: 1.5,
        ),
        labelSmall: GoogleFonts.inter(
          fontSize: AppDimensions.font12,
          fontWeight: FontWeight.w500,
          color: AppColors.textPrimary,
          height: 1.5,
        ),
      ),

      // App Bar Theme
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.backgroundLight,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        titleTextStyle: GoogleFonts.inter(
          fontSize: AppDimensions.font20,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
      ),

      // Card Theme
      cardTheme: CardThemeData(
        color: AppColors.backgroundLight,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radius12),
        ),
      ),

      // Input Decoration Theme
      inputDecorationTheme: InputDecorationTheme(
        fillColor: AppColors.backgroundLight,
        filled: true,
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
          borderSide: const BorderSide(color: AppColors.primaryDark, width: 2),
        ),
        labelStyle: GoogleFonts.inter(
          color: AppColors.textSecondary,
          fontSize: AppDimensions.font14,
        ),
        hintStyle: GoogleFonts.inter(
          color: AppColors.textSecondary,
          fontSize: AppDimensions.font14,
        ),
      ),

      // Bottom Navigation Bar Theme
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.backgroundLight,
        selectedItemColor: AppColors.primaryDark,
        unselectedItemColor: AppColors.textSecondary,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),

      // Dialog Theme
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.backgroundLight,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radius16),
        ),
      ),

      // Chip Theme
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.secondarySilver.withOpacity(0.1),
        selectedColor: AppColors.primaryDark.withOpacity(0.2),
        checkmarkColor: AppColors.primaryDark,
        deleteIconColor: AppColors.primaryDark,
        labelStyle: GoogleFonts.inter(
          color: AppColors.textPrimary,
          fontSize: AppDimensions.font12,
        ),
        secondaryLabelStyle: GoogleFonts.inter(
          color: AppColors.textLight,
          fontSize: AppDimensions.font12,
        ),
        side: const BorderSide(color: AppColors.secondarySilver),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radius8),
        ),
      ),

      // Elevated Button Theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryDark,
          foregroundColor: AppColors.textLight,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.radius12),
          ),
          textStyle: GoogleFonts.inter(
            fontSize: AppDimensions.font16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // Text Button Theme
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primaryDark,
          textStyle: GoogleFonts.inter(
            fontSize: AppDimensions.font14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),

      // Outlined Button Theme
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primaryDark,
          side: const BorderSide(color: AppColors.primaryDark),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.radius12),
          ),
          textStyle: GoogleFonts.inter(
            fontSize: AppDimensions.font14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),

      // Floating Action Button Theme
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.primaryDark,
        foregroundColor: AppColors.textLight,
      ),

      // Divider Theme
      dividerTheme: DividerThemeData(
        color: AppColors.secondarySilver,
        thickness: 1,
      ),

      // SnackBar Theme
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.primaryCharcoal,
        contentTextStyle: GoogleFonts.inter(
          color: AppColors.textLight,
          fontSize: AppDimensions.font14,
        ),
        actionTextColor: AppColors.primaryDark,
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: AppColors.primaryDark,
      scaffoldBackgroundColor: AppColors.backgroundDark,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primaryDark,
        secondary: AppColors.secondarySilver,
        surface: AppColors.primaryCharcoal,
        background: AppColors.backgroundDark,
        error: AppColors.error,
        onPrimary: AppColors.textLight,
        onSecondary: AppColors.textPrimary,
        onSurface: AppColors.textLight,
        onBackground: AppColors.textLight,
        onError: AppColors.textLight,
      ),

      // Typography
      textTheme: GoogleFonts.interTextTheme().copyWith(
        displayLarge: GoogleFonts.inter(
          fontSize: AppDimensions.font48,
          fontWeight: FontWeight.w700,
          color: AppColors.textLight,
          height: 1.2,
        ),
        displayMedium: GoogleFonts.inter(
          fontSize: AppDimensions.font36,
          fontWeight: FontWeight.w600,
          color: AppColors.textLight,
          height: 1.25,
        ),
        displaySmall: GoogleFonts.inter(
          fontSize: AppDimensions.font28,
          fontWeight: FontWeight.w600,
          color: AppColors.textLight,
          height: 1.3,
        ),
        headlineLarge: GoogleFonts.inter(
          fontSize: AppDimensions.font32,
          fontWeight: FontWeight.w600,
          color: AppColors.textLight,
          height: 1.3,
        ),
        headlineMedium: GoogleFonts.inter(
          fontSize: AppDimensions.font24,
          fontWeight: FontWeight.w600,
          color: AppColors.textLight,
          height: 1.35,
        ),
        headlineSmall: GoogleFonts.inter(
          fontSize: AppDimensions.font20,
          fontWeight: FontWeight.w600,
          color: AppColors.textLight,
          height: 1.4,
        ),
        titleLarge: GoogleFonts.inter(
          fontSize: AppDimensions.font18,
          fontWeight: FontWeight.w600,
          color: AppColors.textLight,
          height: 1.4,
        ),
        titleMedium: GoogleFonts.inter(
          fontSize: AppDimensions.font16,
          fontWeight: FontWeight.w500,
          color: AppColors.textLight,
          height: 1.45,
        ),
        titleSmall: GoogleFonts.inter(
          fontSize: AppDimensions.font14,
          fontWeight: FontWeight.w500,
          color: AppColors.textLight,
          height: 1.5,
        ),
        bodyLarge: GoogleFonts.inter(
          fontSize: AppDimensions.font16,
          fontWeight: FontWeight.w400,
          color: AppColors.textLight,
          height: 1.5,
        ),
        bodyMedium: GoogleFonts.inter(
          fontSize: AppDimensions.font14,
          fontWeight: FontWeight.w400,
          color: AppColors.textLight,
          height: 1.5,
        ),
        bodySmall: GoogleFonts.inter(
          fontSize: AppDimensions.font12,
          fontWeight: FontWeight.w400,
          color: AppColors.textLight,
          height: 1.5,
        ),
        labelLarge: GoogleFonts.inter(
          fontSize: AppDimensions.font14,
          fontWeight: FontWeight.w500,
          color: AppColors.textLight,
          height: 1.5,
        ),
        labelMedium: GoogleFonts.inter(
          fontSize: AppDimensions.font12,
          fontWeight: FontWeight.w500,
          color: AppColors.textLight,
          height: 1.5,
        ),
        labelSmall: GoogleFonts.inter(
          fontSize: AppDimensions.font12,
          fontWeight: FontWeight.w500,
          color: AppColors.textLight,
          height: 1.5,
        ),
      ),

      // App Bar Theme
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.primaryCharcoal,
        foregroundColor: AppColors.textLight,
        elevation: 0,
        titleTextStyle: GoogleFonts.inter(
          fontSize: AppDimensions.font20,
          fontWeight: FontWeight.w600,
          color: AppColors.textLight,
        ),
        iconTheme: IconThemeData(color: AppColors.textLight),
      ),

      // Card Theme
      cardTheme: CardThemeData(
        color: AppColors.primaryCharcoal,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radius12),
        ),
      ),

      // Input Decoration Theme
      inputDecorationTheme: InputDecorationTheme(
        fillColor: AppColors.primaryCharcoal,
        filled: true,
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
          borderSide: const BorderSide(color: AppColors.primaryDark, width: 2),
        ),
        labelStyle: GoogleFonts.inter(
          color: AppColors.textSecondary,
          fontSize: AppDimensions.font14,
        ),
        hintStyle: GoogleFonts.inter(
          color: AppColors.textSecondary,
          fontSize: AppDimensions.font14,
        ),
      ),

      // Bottom Navigation Bar Theme
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.primaryCharcoal,
        selectedItemColor: AppColors.primaryDark,
        unselectedItemColor: AppColors.textSecondary,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),

      // Dialog Theme
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.primaryCharcoal,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radius16),
        ),
      ),

      // Chip Theme
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.secondarySilver.withOpacity(0.1),
        selectedColor: AppColors.primaryDark.withOpacity(0.2),
        checkmarkColor: AppColors.primaryDark,
        deleteIconColor: AppColors.primaryDark,
        labelStyle: GoogleFonts.inter(
          color: AppColors.textLight,
          fontSize: AppDimensions.font12,
        ),
        secondaryLabelStyle: GoogleFonts.inter(
          color: AppColors.textLight,
          fontSize: AppDimensions.font12,
        ),
        side: const BorderSide(color: AppColors.secondarySilver),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radius8),
        ),
      ),

      // Elevated Button Theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryDark,
          foregroundColor: AppColors.textLight,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.radius12),
          ),
          textStyle: GoogleFonts.inter(
            fontSize: AppDimensions.font16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // Text Button Theme
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primaryDark,
          textStyle: GoogleFonts.inter(
            fontSize: AppDimensions.font14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),

      // Outlined Button Theme
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primaryDark,
          side: const BorderSide(color: AppColors.primaryDark),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.radius12),
          ),
          textStyle: GoogleFonts.inter(
            fontSize: AppDimensions.font14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),

      // Floating Action Button Theme
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.primaryDark,
        foregroundColor: AppColors.textLight,
      ),

      // Divider Theme
      dividerTheme: DividerThemeData(
        color: AppColors.secondarySilver,
        thickness: 1,
      ),

      // SnackBar Theme
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.primaryCharcoal,
        contentTextStyle: GoogleFonts.inter(
          color: AppColors.textLight,
          fontSize: AppDimensions.font14,
        ),
        actionTextColor: AppColors.primaryDark,
      ),
    );
  }
}
