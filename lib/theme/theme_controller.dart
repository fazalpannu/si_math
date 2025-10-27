import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ThemeController extends GetxController {
  static ThemeController get to => Get.find();

  /// Track if dark mode is enabled
  final RxBool isDarkMode = false.obs;

  /// Track if system theme is being used
  final RxBool useSystemTheme = true.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeTheme();
  }

  /// Initialize theme based on system settings or stored preference
  void _initializeTheme() {
    // Check if we should use system theme
    final systemBrightness =
        WidgetsBinding.instance.platformDispatcher.platformBrightness;
    final isSystemDark = systemBrightness == Brightness.dark;

    // Use system theme by default
    isDarkMode.value = isSystemDark;
    useSystemTheme.value = true;
  }

  /// Toggle between light and dark mode
  void toggleTheme() {
    isDarkMode.toggle();
    useSystemTheme.value = false; // User manually changed theme
  }

  /// Switch to light mode
  void setLightMode() {
    isDarkMode.value = false;
    useSystemTheme.value = false;
  }

  /// Switch to dark mode
  void setDarkMode() {
    isDarkMode.value = true;
    useSystemTheme.value = false;
  }

  /// Enable system theme detection
  void enableSystemTheme() {
    useSystemTheme.value = true;
    final systemBrightness = MediaQuery.platformBrightnessOf(Get.context!);
    isDarkMode.value = systemBrightness == Brightness.dark;
  }

  /// Get current brightness
  Brightness get currentBrightness =>
      isDarkMode.value ? Brightness.dark : Brightness.light;

  /// Check if theme should follow system
  bool get followsSystemTheme => useSystemTheme.value;
}
