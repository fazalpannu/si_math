import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/route_manager.dart';
import 'package:si_math/Profile/Profile.dart';
import 'package:si_math/Profile/ProfileScreen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Widget _buildSettingItem({
    required String iconPath, // asset image path
    required String text,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        // margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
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
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
            ),
            (text.contains("Profile") || text.contains("Change Language"))
                ? const Icon(Icons.arrow_forward_ios,
                    size: 18, color: Colors.grey)
                : Container(),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          "Settings",
          style: TextStyle(
            fontFamily: "Montserrat Alternates",
            fontWeight: FontWeight.w700, // Bold
            fontStyle: FontStyle.normal,
            fontSize: 25.49,
            height: 32.77 / 25.49, // line-height ÷ font-size ≈ 1.285
            letterSpacing: 0.09,
            color: Colors.black, // change if you have a specific color
          ),
        ),
        // centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(children: [
          // Profile Image Picker (Asset default)
          SizedBox(height: 20),
          InkWell(
              onTap: () {
                // open image picker
              },
              child: Stack(
                children: [
                  Center(
                    child: CircleAvatar(
                      radius: 60,
                      backgroundColor: Colors.grey[300],
                      backgroundImage: const AssetImage("assets/img.png"),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: MediaQuery.of(context).size.width / 2 -
                        60, // aligns to avatar edge
                    child: Container(
                      width: 31.12,
                      height: 31.12,
                      decoration: BoxDecoration(
                        color: const Color(0xFFCF4233), // background
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0x26000000), // #00000026
                            offset: const Offset(0, 1.3),
                            blurRadius: 3.89,
                            spreadRadius: 1.3,
                          ),
                          BoxShadow(
                            color: const Color(0x4D000000), // #0000004D
                            offset: const Offset(0, 1.3),
                            blurRadius: 2.59,
                          ),
                        ],
                      ),
                      child: Center(
                        child: Image.asset(
                          "assets/pin.png", // your pin icon
                          width: 16,
                          height: 16,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
                ],
              )),

          SizedBox(height: 30),
          // Custom Options with Assets
          _buildSettingItem(
            iconPath: "assets/profile.png",
            text: "Profile",
            onTap: () {
              Get.to(() => ProfileForm());
            },
          ),
          _buildSettingItem(
            iconPath: "assets/language.png",
            text: "Change Languages",
            onTap: () {},
          ),
          InkWell(
            onTap: () {},
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              // margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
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
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w500),
                    ),
                  ),
                  Image.asset("assets/onoff.png", height: 43, width: 43),
                ],
              ),
            ),
          ),
          _buildSettingItem(
            iconPath: "assets/rate_us.png",
            text: "Rate us",
            onTap: () {},
          ),
          InkWell(
            onTap: () {},
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              // margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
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
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w500),
                    ),
                  ),
                  Image.asset("assets/arrowright.png", height: 43, width: 43),
                ],
              ),
            ),
          ),
          InkWell(
            onTap: () {},
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              // margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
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
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w500),
                    ),
                  ),
                  Image.asset("assets/arrowright.png", height: 43, width: 43),
                ],
              ),
            ),
          ),

          _buildSettingItem(
            iconPath: "assets/privacy.png",
            text: "Privacy",
            onTap: () {},
          ),
        ]),
      ),
    );
  }
}
