// import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:si_math/SplashScreen.dart';
import 'package:si_math/theme/app_themes.dart';
import 'package:si_math/theme/theme_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // important!flutter
  // await Firebase.initializeApp();
  
  // Initialize ThemeController
  Get.put(ThemeController());
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final themeController = Get.find<ThemeController>();
      return GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Si Math',
        
        // Light theme
        theme: AppThemes.lightTheme(),
        
        // Dark theme
        darkTheme: AppThemes.darkTheme(),
        
        // Follow device theme setting or use selected theme
        themeMode: themeController.useSystemTheme.value
            ? ThemeMode.system
            : (themeController.isDarkMode.value
                ? ThemeMode.dark
                : ThemeMode.light),
        
        home: const SplashScreen(),
      );
    });
  }
}
