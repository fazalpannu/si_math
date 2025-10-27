import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppThemes {
  // ============= LIGHT THEME =============
  static ThemeData lightTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.lightScaffold,
      
      // Color Scheme
      colorScheme: ColorScheme.light(
        brightness: Brightness.light,
        primary: AppColors.lightPrimary,
        onPrimary: AppColors.lightOnPrimary,
        secondary: AppColors.lightSecondary,
        onSecondary: AppColors.lightOnPrimary,
        tertiary: Colors.deepPurple,
        onTertiary: Colors.white,
        surface: AppColors.lightSurface,
        onSurface: AppColors.lightOnSurface,
        error: AppColors.lightError,
        onError: Colors.white,
        outline: AppColors.lightOutline,
      ),
      
      // App Bar Theme
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.lightSurface,
        foregroundColor: AppColors.lightOnSurface,
        elevation: 1,
        centerTitle: false,
        titleTextStyle: const TextStyle(
          color: AppColors.lightOnSurface,
          fontSize: 20,
          fontWeight: FontWeight.w600,
          fontFamily: 'Look Boys',
        ),
        iconTheme: const IconThemeData(
          color: AppColors.lightOnSurface,
          size: 24,
        ),
      ),
      
      // Card Theme
      cardTheme: CardTheme(
        color: AppColors.lightCardBackground,
        elevation: 1,
        margin: const EdgeInsets.all(8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(
            color: AppColors.lightBorder,
            width: 1,
          ),
        ),
      ),
      
      // Button Themes
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.lightPrimary,
          foregroundColor: AppColors.lightOnPrimary,
          elevation: 4,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontFamily: 'Look Boys',
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.lightPrimary,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          textStyle: const TextStyle(
            fontFamily: 'Look Boys',
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.lightPrimary,
          side: const BorderSide(
            color: AppColors.lightOutline,
            width: 2,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontFamily: 'Look Boys',
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      
      // Input Decoration Theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.lightSurfaceVariant,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: AppColors.lightBorder,
            width: 1,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: AppColors.lightBorder,
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: AppColors.lightPrimary,
            width: 2,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: AppColors.lightError,
            width: 1,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: AppColors.lightError,
            width: 2,
          ),
        ),
        labelStyle: const TextStyle(
          color: AppColors.lightOnSurfaceSecondary,
          fontFamily: 'Look Boys',
          fontSize: 14,
        ),
        hintStyle: const TextStyle(
          color: AppColors.lightOnSurfaceInactive,
          fontFamily: 'Look Boys',
          fontSize: 14,
        ),
        errorStyle: const TextStyle(
          color: AppColors.lightError,
          fontSize: 12,
        ),
      ),
      
      // Text Themes
      textTheme: TextTheme(
        displayLarge: const TextStyle(
          color: AppColors.lightOnSurface,
          fontFamily: 'Look Boys',
          fontSize: 32,
          fontWeight: FontWeight.bold,
        ),
        displayMedium: const TextStyle(
          color: AppColors.lightOnSurface,
          fontFamily: 'Look Boys',
          fontSize: 28,
          fontWeight: FontWeight.bold,
        ),
        displaySmall: const TextStyle(
          color: AppColors.lightOnSurface,
          fontFamily: 'Look Boys',
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
        headlineLarge: const TextStyle(
          color: AppColors.lightOnSurface,
          fontFamily: 'Look Boys',
          fontSize: 22,
          fontWeight: FontWeight.w700,
        ),
        headlineMedium: const TextStyle(
          color: AppColors.lightOnSurface,
          fontFamily: 'Look Boys',
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
        headlineSmall: const TextStyle(
          color: AppColors.lightOnSurface,
          fontFamily: 'Look Boys',
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
        titleLarge: const TextStyle(
          color: AppColors.lightOnSurface,
          fontFamily: 'Look Boys',
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
        titleMedium: const TextStyle(
          color: AppColors.lightOnSurface,
          fontFamily: 'Look Boys',
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        titleSmall: const TextStyle(
          color: AppColors.lightOnSurface,
          fontFamily: 'Look Boys',
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: const TextStyle(
          color: AppColors.lightOnSurface,
          fontFamily: 'Look Boys',
          fontSize: 16,
          fontWeight: FontWeight.w400,
        ),
        bodyMedium: const TextStyle(
          color: AppColors.lightOnSurface,
          fontFamily: 'Look Boys',
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
        bodySmall: const TextStyle(
          color: AppColors.lightOnSurfaceSecondary,
          fontFamily: 'Look Boys',
          fontSize: 12,
          fontWeight: FontWeight.w400,
        ),
        labelLarge: const TextStyle(
          color: AppColors.lightOnSurface,
          fontFamily: 'Look Boys',
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        labelMedium: const TextStyle(
          color: AppColors.lightOnSurface,
          fontFamily: 'Look Boys',
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
        labelSmall: const TextStyle(
          color: AppColors.lightOnSurfaceSecondary,
          fontFamily: 'Look Boys',
          fontSize: 10,
          fontWeight: FontWeight.w600,
        ),
      ),
      
      // Icon Theme
      iconTheme: const IconThemeData(
        color: AppColors.lightOnSurface,
        size: 24,
      ),
      
      // Bottom Navigation Bar Theme
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.lightSurface,
        selectedItemColor: AppColors.lightPrimary,
        unselectedItemColor: AppColors.lightOnSurfaceInactive,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
        selectedLabelStyle: const TextStyle(
          fontFamily: 'Look Boys',
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
        unselectedLabelStyle: const TextStyle(
          fontFamily: 'Look Boys',
          fontWeight: FontWeight.w400,
          fontSize: 12,
        ),
      ),
      
      // Divider Theme
      dividerTheme: const DividerThemeData(
        color: AppColors.lightBorder,
        thickness: 1,
        space: 16,
      ),
      
      // Floating Action Button Theme
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.lightPrimary,
        foregroundColor: AppColors.lightOnPrimary,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }

  // ============= DARK THEME =============
  static ThemeData darkTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.darkScaffold,
      
      // Color Scheme
      colorScheme: ColorScheme.dark(
        brightness: Brightness.dark,
        primary: AppColors.darkPrimary,
        onPrimary: AppColors.darkOnPrimary,
        secondary: AppColors.darkSecondary,
        onSecondary: AppColors.darkOnPrimary,
        tertiary: Colors.deepPurple.shade300,
        onTertiary: Colors.black,
        surface: AppColors.darkSurface,
        onSurface: AppColors.darkOnSurface,
        error: AppColors.darkError,
        onError: Colors.black,
        outline: AppColors.darkOutline,
      ),
      
      // App Bar Theme
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.darkSurface,
        foregroundColor: AppColors.darkOnSurface,
        elevation: 1,
        centerTitle: false,
        titleTextStyle: const TextStyle(
          color: AppColors.darkOnSurface,
          fontSize: 20,
          fontWeight: FontWeight.w600,
          fontFamily: 'Look Boys',
        ),
        iconTheme: const IconThemeData(
          color: AppColors.darkOnSurface,
          size: 24,
        ),
      ),
      
      // Card Theme
      cardTheme: CardTheme(
        color: AppColors.darkCardBackground,
        elevation: 1,
        margin: const EdgeInsets.all(8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(
            color: AppColors.darkBorder,
            width: 1,
          ),
        ),
      ),
      
      // Button Themes
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.darkPrimary,
          foregroundColor: AppColors.darkOnPrimary,
          elevation: 4,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontFamily: 'Look Boys',
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.darkPrimary,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          textStyle: const TextStyle(
            fontFamily: 'Look Boys',
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.darkPrimary,
          side: const BorderSide(
            color: AppColors.darkOutline,
            width: 2,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontFamily: 'Look Boys',
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      
      // Input Decoration Theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.darkSurfaceVariant,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: AppColors.darkBorder,
            width: 1,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: AppColors.darkBorder,
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: AppColors.darkPrimary,
            width: 2,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: AppColors.darkError,
            width: 1,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: AppColors.darkError,
            width: 2,
          ),
        ),
        labelStyle: const TextStyle(
          color: AppColors.darkOnSurfaceSecondary,
          fontFamily: 'Look Boys',
          fontSize: 14,
        ),
        hintStyle: const TextStyle(
          color: AppColors.darkOnSurfaceInactive,
          fontFamily: 'Look Boys',
          fontSize: 14,
        ),
        errorStyle: const TextStyle(
          color: AppColors.darkError,
          fontSize: 12,
        ),
      ),
      
      // Text Themes
      textTheme: TextTheme(
        displayLarge: const TextStyle(
          color: AppColors.darkOnSurface,
          fontFamily: 'Look Boys',
          fontSize: 32,
          fontWeight: FontWeight.bold,
        ),
        displayMedium: const TextStyle(
          color: AppColors.darkOnSurface,
          fontFamily: 'Look Boys',
          fontSize: 28,
          fontWeight: FontWeight.bold,
        ),
        displaySmall: const TextStyle(
          color: AppColors.darkOnSurface,
          fontFamily: 'Look Boys',
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
        headlineLarge: const TextStyle(
          color: AppColors.darkOnSurface,
          fontFamily: 'Look Boys',
          fontSize: 22,
          fontWeight: FontWeight.w700,
        ),
        headlineMedium: const TextStyle(
          color: AppColors.darkOnSurface,
          fontFamily: 'Look Boys',
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
        headlineSmall: const TextStyle(
          color: AppColors.darkOnSurface,
          fontFamily: 'Look Boys',
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
        titleLarge: const TextStyle(
          color: AppColors.darkOnSurface,
          fontFamily: 'Look Boys',
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
        titleMedium: const TextStyle(
          color: AppColors.darkOnSurface,
          fontFamily: 'Look Boys',
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        titleSmall: const TextStyle(
          color: AppColors.darkOnSurface,
          fontFamily: 'Look Boys',
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: const TextStyle(
          color: AppColors.darkOnSurface,
          fontFamily: 'Look Boys',
          fontSize: 16,
          fontWeight: FontWeight.w400,
        ),
        bodyMedium: const TextStyle(
          color: AppColors.darkOnSurface,
          fontFamily: 'Look Boys',
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
        bodySmall: const TextStyle(
          color: AppColors.darkOnSurfaceSecondary,
          fontFamily: 'Look Boys',
          fontSize: 12,
          fontWeight: FontWeight.w400,
        ),
        labelLarge: const TextStyle(
          color: AppColors.darkOnSurface,
          fontFamily: 'Look Boys',
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        labelMedium: const TextStyle(
          color: AppColors.darkOnSurface,
          fontFamily: 'Look Boys',
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
        labelSmall: const TextStyle(
          color: AppColors.darkOnSurfaceSecondary,
          fontFamily: 'Look Boys',
          fontSize: 10,
          fontWeight: FontWeight.w600,
        ),
      ),
      
      // Icon Theme
      iconTheme: const IconThemeData(
        color: AppColors.darkOnSurface,
        size: 24,
      ),
      
      // Bottom Navigation Bar Theme
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.darkSurface,
        selectedItemColor: AppColors.darkPrimary,
        unselectedItemColor: AppColors.darkOnSurfaceInactive,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
        selectedLabelStyle: const TextStyle(
          fontFamily: 'Look Boys',
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
        unselectedLabelStyle: const TextStyle(
          fontFamily: 'Look Boys',
          fontWeight: FontWeight.w400,
          fontSize: 12,
        ),
      ),
      
      // Divider Theme
      dividerTheme: const DividerThemeData(
        color: AppColors.darkBorder,
        thickness: 1,
        space: 16,
      ),
      
      // Floating Action Button Theme
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.darkPrimary,
        foregroundColor: AppColors.darkOnPrimary,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }
}
