# 🌓 Dark Mode Implementation Guide - SI Math App

## Overview

The SI Math app now supports both **Light Mode** and **Dark Mode** with **automatic system theme detection**. The implementation uses a centralized color system, GetX for state management, and Material Design 3 themes.

---

## 📂 File Structure

```
lib/
├── theme/
│   ├── app_colors.dart           # Centralized color definitions
│   ├── app_themes.dart           # Light & Dark ThemeData
│   └── theme_controller.dart     # GetX controller for theme state
├── main.dart                      # Updated with theme system
├── Auth/
│   └── SignIn.dart               # Updated with theme colors
├── Home/
│   └── Dashboard.dart            # Updated with theme colors
├── Profile/
│   └── Setting.dart              # Includes theme toggle
├── Widget/
│   ├── PrimaryButton.dart        # Updated with theme
│   ├── Button.dart               # Updated with theme
│   ├── CardButton.dart           # Updated with theme
│   ├── TextField.dart            # Updated with theme
│   ├── ProfileTextField.dart     # Updated with theme
│   ├── InviteFriend.dart         # Updated with theme
│   └── CustomBottomBar.dart      # Updated with theme
└── ...
```

---

## 🎨 Color System

### Light Mode Colors
- **Surface (Background):** `#FFFFFF` (White)
- **On Surface (Text):** `#18181B` (Dark Gray)
- **Primary (Buttons):** `#CF4233` (Red)
- **Secondary:** `#DB665A` (Light Red)
- **Outline (Borders):** `#E5E5E5` (Light Gray)

### Dark Mode Colors
- **Surface (Background):** `#121212` (Dark Gray)
- **On Surface (Text):** `#F5F5F5` (White/Light)
- **Primary (Buttons):** `#FF6B5E` (Bright Red)
- **Secondary:** `#FF8B7F` (Light Coral)
- **Outline (Borders):** `#424242` (Dark Gray)

All colors are defined in `lib/theme/app_colors.dart` with semantic naming.

---

## 🎛️ Theme Controller

**File:** `lib/theme/theme_controller.dart`

### Key Methods:

```dart
// Toggle between light and dark mode
themeController.toggleTheme();

// Set specific mode
themeController.setLightMode();
themeController.setDarkMode();

// Enable system theme detection
themeController.enableSystemTheme();

// Check current state
bool isDark = themeController.isDarkMode.value;
bool followsSystem = themeController.followsSystemTheme;
```

### Properties:

```dart
// Observable theme states
final isDarkMode = false.obs;           // Current mode
final useSystemTheme = true.obs;        // Follow device settings

// Getters
Brightness currentBrightness
bool followsSystemTheme
```

---

## 🎨 Theme Application

### In Widgets

```dart
// Get current brightness
final isDark = Theme.of(context).brightness == Brightness.dark;

// Use theme colors
color: isDark ? AppColors.darkPrimary : AppColors.lightPrimary,
backgroundColor: isDark ? AppColors.darkSurface : AppColors.lightSurface,
```

### In main.dart

```dart
return GetMaterialApp(
  theme: AppThemes.lightTheme(),
  darkTheme: AppThemes.darkTheme(),
  themeMode: themeController.useSystemTheme.value
      ? ThemeMode.system
      : (themeController.isDarkMode.value
          ? ThemeMode.dark
          : ThemeMode.light),
  home: const SplashScreen(),
);
```

---

## 🔧 How to Use

### For Developers

1. **Import the color system:**
   ```dart
   import 'package:si_math/theme/app_colors.dart';
   ```

2. **Get current brightness:**
   ```dart
   final isDark = Theme.of(context).brightness == Brightness.dark;
   ```

3. **Apply colors conditionally:**
   ```dart
   Container(
     color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
     child: Text(
       'Hello',
       style: TextStyle(
         color: isDark ? AppColors.darkOnSurface : AppColors.lightOnSurface,
       ),
     ),
   )
   ```

### For Users

1. **Access Theme Settings:**
   - Go to Profile → Settings
   - Tap the "Theme" option

2. **Theme Options:**
   - **Follow System:** Uses device settings (default)
   - **Light Mode:** Force light theme
   - **Dark Mode:** Force dark theme

3. **Visual Indicator:**
   - Light mode icon: ☀️ (sun)
   - Dark mode icon: 🌙 (moon)
   - System mode icon: 📱 (phone)

---

## 📋 Updated Components

### ✅ Fully Updated (7 Widgets)
- ✓ PrimaryButton
- ✓ Button
- ✓ CardButton
- ✓ TextField
- ✓ ProfileTextField
- ✓ InviteFriend
- ✓ CustomBottomBar

### ✅ Partially Updated (Key Screens)
- ✓ main.dart
- ✓ SignIn.dart
- ✓ Dashboard.dart
- ✓ Setting.dart (with toggle)

### 📝 To Be Updated (Other Screens)
The following screens should be updated following the same pattern:
- `lib/Auth/SignUp.dart`
- `lib/Auth/OnBoarding.dart`
- `lib/Home/DailyChallengeScreen.dart`
- `lib/Home/DailyMissionScreen.dart`
- `lib/Home/Lesson.dart`
- `lib/Home/KuMath.dart`
- `lib/Home/Leaderboard.dart`
- `lib/Home/ReportCardScreen.dart`
- `lib/Home/SearchScreen.dart`
- `lib/Profile/Profile.dart`
- `lib/Profile/ProfileScreen.dart`
- And other profile-related screens

---

## 🎨 Updating Existing Screens

### Pattern to Follow

1. **Import theme colors:**
   ```dart
   import 'package:si_math/theme/app_colors.dart';
   ```

2. **Get brightness in build method:**
   ```dart
   @override
   Widget build(BuildContext context) {
     final isDark = Theme.of(context).brightness == Brightness.dark;
   ```

3. **Replace hardcoded colors:**
   ```dart
   // Before
   backgroundColor: const Color(0xFFFFFFFF),
   
   // After
   backgroundColor: isDark ? AppColors.darkSurface : AppColors.lightSurface,
   ```

4. **Handle gradient colors:**
   ```dart
   // For gradients, create separate colors for dark mode
   LinearGradient(
     colors: isDark
         ? [AppColors.darkGradientStart1, AppColors.darkGradientEnd1]
         : [AppColors.lightGradientStart1, AppColors.lightGradientEnd1],
   ),
   ```

---

## 🌐 System Theme Detection

The app automatically detects the device's theme setting on startup:

```dart
// On initialization
final systemBrightness = MediaQuery.platformBrightnessOf(Get.context!);
final isSystemDark = systemBrightness == Brightness.dark;

// Theme updates when device setting changes
// (automatic via Flutter's theme system)
```

---

## 🧪 Testing

### Test Light Mode:
1. Go to Settings
2. Select "Light Mode"
3. Verify all screens display correctly

### Test Dark Mode:
1. Go to Settings
2. Select "Dark Mode"
3. Verify all screens display correctly with proper contrast

### Test System Theme:
1. Go to Settings
2. Select "Follow System"
3. Change device theme in device settings
4. App should update automatically

### Contrast Testing:
- Ensure text is readable (WCAG AA standard)
- Check button states (enabled, disabled, pressed)
- Verify border colors are visible
- Test shadows and elevation

---

## 🔄 Future Enhancements

### Planned Features:
- [ ] Theme persistence (save to local storage)
- [ ] Custom theme colors
- [ ] High contrast mode for accessibility
- [ ] Animated theme transitions
- [ ] Per-screen theme overrides
- [ ] Time-based automatic theme switching
- [ ] Analytics tracking for theme preference

### Performance Considerations:
- All theme data is immutable
- Theme switching is instant (GetX observable)
- No rebuild of entire widget tree
- Efficient color lookups (static constants)

---

## 📚 Material Design 3 Reference

This implementation follows Material Design 3 guidelines:
- [Material 3 Documentation](https://m3.material.io/)
- [Flutter Material 3 Implementation](https://flutter.dev/docs/release/breaking-changes/material-3-migration)

### Color System:
- Primary: Main brand color (Red)
- Secondary: Supporting color
- Tertiary: Accent color (Purple)
- Neutral: Backgrounds
- Error: Status indicators

---

## 🐛 Troubleshooting

### Issue: Theme not updating across screens
**Solution:** Ensure all screens use `Theme.of(context).brightness` or GetX Obx widget.

### Issue: Colors look washed out in dark mode
**Solution:** Check if the color is too dark. Use `AppColors.darkPrimaryLight` or similar light variants.

### Issue: Text not visible on background
**Solution:** Use `AppColors.darkOnSurface` for text in dark backgrounds.

### Issue: Borders not visible
**Solution:** Use `AppColors.darkBorder` or `AppColors.lightBorder` depending on context.

---

## 📞 Support

For questions or issues with the theme system:
1. Check this documentation
2. Review `lib/theme/app_colors.dart` for all available colors
3. Review `lib/theme/app_themes.dart` for theme configuration
4. Check updated screen examples (SignIn, Dashboard, Settings)

---

## 📝 Changelog

### v1.0.0 - Initial Implementation
- ✅ Centralized color system
- ✅ Light and Dark themes
- ✅ System theme detection
- ✅ GetX theme controller
- ✅ Updated core widgets (7 files)
- ✅ Updated key screens (4 files)
- ✅ Settings theme toggle UI

---

**Last Updated:** October 2025
**Status:** ✅ Active & Maintained
