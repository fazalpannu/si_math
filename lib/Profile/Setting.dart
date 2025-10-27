import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/route_manager.dart';
import 'package:si_math/Profile/Profile.dart';
import 'package:si_math/Profile/ProfileScreen.dart';
import 'package:si_math/theme/app_colors.dart';
import 'package:si_math/theme/theme_controller.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Widget _buildSettingItem({
    required String iconPath, // asset image path
    required String text,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCardBackground : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isDark ? AppColors.darkBorder : Colors.grey[300]!,
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Image.asset(
              iconPath,
              height: 43,
              width: 43,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: isDark ? AppColors.darkOnSurface : Colors.black,
                ),
              ),
            ),
            (text.contains("Profile") || text.contains("Change Language"))
                ? Icon(
                  Icons.arrow_forward_ios,
                  size: 18,
                  color: isDark ? AppColors.darkOnSurfaceInactive : Colors.grey,
                )
                : Container(),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final themeController = Get.find<ThemeController>();
    
    return Scaffold(
      backgroundColor: isDark ? AppColors.darkScaffold : Colors.white,
      appBar: AppBar(
        backgroundColor: isDark ? AppColors.darkSurface : Colors.white,
        title: Text(
          "Settings",
          style: TextStyle(
            fontFamily: "Montserrat Alternates",
            fontWeight: FontWeight.w700,
            fontStyle: FontStyle.normal,
            fontSize: 25.49,
            height: 32.77 / 25.49,
            letterSpacing: 0.09,
            color: isDark ? AppColors.darkOnSurface : Colors.black,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Profile Image Picker (Asset default)
              const SizedBox(height: 20),
              InkWell(
                onTap: () {
                  // open image picker
                },
                child: Stack(
                  children: [
                    Center(
                      child: CircleAvatar(
                        radius: 60,
                        backgroundColor: isDark ? AppColors.darkBorder : Colors.grey[300],
                        backgroundImage: const AssetImage("assets/img.png"),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: MediaQuery.of(context).size.width / 2 - 60,
                      child: Container(
                        width: 31.12,
                        height: 31.12,
                        decoration: BoxDecoration(
                          color: AppColors.lightPrimary,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0x26000000),
                              offset: const Offset(0, 1.3),
                              blurRadius: 3.89,
                              spreadRadius: 1.3,
                            ),
                            BoxShadow(
                              color: const Color(0x4D000000),
                              offset: const Offset(0, 1.3),
                              blurRadius: 2.59,
                            ),
                          ],
                        ),
                        child: Center(
                          child: Image.asset(
                            "assets/pin.png",
                            width: 16,
                            height: 16,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),
              
              // Theme Toggle Setting
              Obx(
                () => Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkCardBackground : Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isDark ? AppColors.darkBorder : Colors.grey[300]!,
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        themeController.isDarkMode.value ? Icons.dark_mode : Icons.light_mode,
                        size: 32,
                        color: isDark ? AppColors.darkPrimary : AppColors.lightPrimary,
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Theme",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: isDark ? AppColors.darkOnSurface : Colors.black,
                              ),
                            ),
                            Text(
                              themeController.useSystemTheme.value
                                  ? "Follow System"
                                  : (themeController.isDarkMode.value ? "Dark Mode" : "Light Mode"),
                              style: TextStyle(
                                fontSize: 12,
                                color: isDark ? AppColors.darkOnSurfaceSecondary : Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                      PopupMenuButton<String>(
                        onSelected: (value) {
                          if (value == 'system') {
                            themeController.enableSystemTheme();
                          } else if (value == 'light') {
                            themeController.setLightMode();
                          } else if (value == 'dark') {
                            themeController.setDarkMode();
                          }
                        },
                        itemBuilder: (BuildContext context) => [
                          PopupMenuItem(
                            value: 'system',
                            child: Row(
                              children: [
                                Icon(
                                  Icons.phone_iphone,
                                  size: 20,
                                  color: isDark ? AppColors.darkOnSurface : Colors.black,
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  'Follow System',
                                  style: TextStyle(
                                    color: isDark ? AppColors.darkOnSurface : Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          PopupMenuItem(
                            value: 'light',
                            child: Row(
                              children: [
                                Icon(
                                  Icons.light_mode,
                                  size: 20,
                                  color: isDark ? AppColors.darkOnSurface : Colors.black,
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  'Light Mode',
                                  style: TextStyle(
                                    color: isDark ? AppColors.darkOnSurface : Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          PopupMenuItem(
                            value: 'dark',
                            child: Row(
                              children: [
                                Icon(
                                  Icons.dark_mode,
                                  size: 20,
                                  color: isDark ? AppColors.darkOnSurface : Colors.black,
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  'Dark Mode',
                                  style: TextStyle(
                                    color: isDark ? AppColors.darkOnSurface : Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                        icon: Icon(
                          Icons.more_vert,
                          color: isDark ? AppColors.darkOnSurface : Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Custom Options with Assets
              _buildSettingItem(
                iconPath: "assets/profile.png",
                text: "Profile",
                isDark: isDark,
                onTap: () {
                  Get.to(() => const ProfileForm());
                },
              ),
              const SizedBox(height: 12),
              _buildSettingItem(
                iconPath: "assets/language.png",
                text: "Change Languages",
                isDark: isDark,
                onTap: () {},
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkCardBackground : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isDark ? AppColors.darkBorder : Colors.grey[300]!,
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    Image.asset(
                      "assets/pnotification.png",
                      height: 43,
                      width: 43,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        "Notification",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: isDark ? AppColors.darkOnSurface : Colors.black,
                        ),
                      ),
                    ),
                    Image.asset("assets/onoff.png", height: 43, width: 43),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              _buildSettingItem(
                iconPath: "assets/rate_us.png",
                text: "Rate us",
                isDark: isDark,
                onTap: () {},
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkCardBackground : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isDark ? AppColors.darkBorder : Colors.grey[300]!,
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    Image.asset(
                      "assets/share.png",
                      height: 43,
                      width: 43,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        "Share App",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: isDark ? AppColors.darkOnSurface : Colors.black,
                        ),
                      ),
                    ),
                    Image.asset("assets/arrowright.png", height: 43, width: 43),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkCardBackground : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isDark ? AppColors.darkBorder : Colors.grey[300]!,
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    Image.asset(
                      "assets/subcribe.png",
                      height: 43,
                      width: 43,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        "Subscribe",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: isDark ? AppColors.darkOnSurface : Colors.black,
                        ),
                      ),
                    ),
                    Image.asset("assets/arrowright.png", height: 43, width: 43),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              _buildSettingItem(
                iconPath: "assets/privacy.png",
                text: "Privacy",
                isDark: isDark,
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
