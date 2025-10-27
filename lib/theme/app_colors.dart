import 'package:flutter/material.dart';

class AppColors {
  // ============= LIGHT MODE COLORS =============
  
  // Backgrounds
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceVariant = Color(0xFFF5F5F5);
  static const Color lightScaffold = Color(0xFFFFFFFF);
  
  // Text Colors
  static const Color lightOnSurface = Color(0xFF18181B);
  static const Color lightOnSurfaceVariant = Color(0xFF666666);
  static const Color lightOnSurfaceSecondary = Color(0xFF666666);
  static const Color lightOnSurfaceInactive = Color(0xFFB3B3B3);
  
  // Primary Colors (Red/Orange theme)
  static const Color lightPrimary = Color(0xFFCF4233);
  static const Color lightPrimaryLight = Color(0xFFDB665A);
  static const Color lightPrimaryDark = Color(0xFFA63C30);
  static const Color lightOnPrimary = Color(0xFFFFFFFF);
  
  // Secondary Colors
  static const Color lightSecondary = Color(0xFFDB665A);
  static const Color lightSecondaryLight = Color(0xFFEDC6B7);
  static const Color lightSecondaryDark = Color(0xFFA63C30);
  
  // Accent & UI Elements
  static const Color lightOutline = Color(0xFFE5E5E5);
  static const Color lightBorder = Color(0xFFE5E5E5);
  static const Color lightShadow = Color(0xFFFFDFDB);
  static const Color lightDisabled = Color(0xFFE5E5E5);
  
  // Status Colors
  static const Color lightSuccess = Color(0xFF4CAF50);
  static const Color lightError = Color(0xFFCF4233);
  static const Color lightWarning = Color(0xFFFF9800);
  static const Color lightInfo = Color(0xFF2196F3);
  
  // Gradient Colors (Light Mode)
  static const Color lightGradientStart1 = Color(0xFFEDC6B7);
  static const Color lightGradientEnd1 = Color(0xFFDB665A);
  
  static const Color lightGradientStart2 = Color(0xFF1B4D3E);
  static const Color lightGradientEnd2 = Color(0xFF2D5F4F);
  
  static const Color lightGradientStart3 = Color(0xFF8B3A2C);
  static const Color lightGradientEnd3 = Color(0xFFB84A3A);
  
  // Special Colors (Light)
  static const Color lightGameBg = Color(0xFF1B4D3E);
  static const Color lightCardBackground = Color(0xFFFFFFFF);
  
  // ============= DARK MODE COLORS =============
  
  // Backgrounds
  static const Color darkSurface = Color(0xFF121212);
  static const Color darkSurfaceVariant = Color(0xFF1E1E1E);
  static const Color darkScaffold = Color(0xFF0A0A0A);
  
  // Text Colors
  static const Color darkOnSurface = Color(0xFFF5F5F5);
  static const Color darkOnSurfaceVariant = Color(0xFFB3B3B3);
  static const Color darkOnSurfaceSecondary = Color(0xFFB3B3B3);
  static const Color darkOnSurfaceInactive = Color(0xFF666666);
  
  // Primary Colors (Brighter red for dark mode)
  static const Color darkPrimary = Color(0xFFFF6B5E);
  static const Color darkPrimaryLight = Color(0xFFFF8B7F);
  static const Color darkPrimaryDark = Color(0xFFC94232);
  static const Color darkOnPrimary = Color(0xFF000000);
  
  // Secondary Colors
  static const Color darkSecondary = Color(0xFFFF8B7F);
  static const Color darkSecondaryLight = Color(0xFFFFB5A3);
  static const Color darkSecondaryDark = Color(0xFFD9562A);
  
  // Accent & UI Elements
  static const Color darkOutline = Color(0xFF424242);
  static const Color darkBorder = Color(0xFF2A2A2A);
  static const Color darkShadow = Color(0xFF1A1A1A);
  static const Color darkDisabled = Color(0xFF3A3A3A);
  
  // Status Colors
  static const Color darkSuccess = Color(0xFF66BB6A);
  static const Color darkError = Color(0xFFFF6B5E);
  static const Color darkWarning = Color(0xFFFFB74D);
  static const Color darkInfo = Color(0xFF64B5F6);
  
  // Gradient Colors (Dark Mode)
  static const Color darkGradientStart1 = Color(0xFF3D2F2A);
  static const Color darkGradientEnd1 = Color(0xFF5A3C35);
  
  static const Color darkGradientStart2 = Color(0xFF1B4D3E);
  static const Color darkGradientEnd2 = Color(0xFF2D5F4F);
  
  static const Color darkGradientStart3 = Color(0xFF5A2416);
  static const Color darkGradientEnd3 = Color(0xFF7A2F1E);
  
  // Special Colors (Dark)
  static const Color darkGameBg = Color(0xFF1B4D3E);
  static const Color darkCardBackground = Color(0xFF1E1E1E);
  
  // ============= UTILITY METHODS =============
  
  /// Get color based on brightness
  static Color getSurfaceColor(bool isDark) =>
      isDark ? darkSurface : lightSurface;
      
  static Color getOnSurfaceColor(bool isDark) =>
      isDark ? darkOnSurface : lightOnSurface;
      
  static Color getPrimaryColor(bool isDark) =>
      isDark ? darkPrimary : lightPrimary;
      
  static Color getSecondaryColor(bool isDark) =>
      isDark ? darkSecondary : lightSecondary;
      
  static Color getOutlineColor(bool isDark) =>
      isDark ? darkOutline : lightOutline;
}
