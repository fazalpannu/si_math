import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/route_manager.dart';
import 'package:si_math/Auth/GetStarted.dart';
import 'package:si_math/Auth/SignIn.dart';
import 'package:si_math/Widget/Button.dart';
import 'package:si_math/Widget/PrimaryButton.dart';
import 'package:si_math/theme/app_colors.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
        backgroundColor: isDark ? AppColors.darkScaffold : Colors.transparent,
        body: Stack(
      children: [
        /// Background Image
        Positioned.fill(
          child: FittedBox(
              fit: BoxFit.cover,
              child: Image.asset(
                'assets/Onboarding.png',
              )),
        ),

        /// Foreground content (centered)
        Align(
          alignment: Alignment.center,
          child: Padding(
            padding: const EdgeInsets.only(
                top: 200,
                left: 22,
                right: 22,
                bottom: 22), // Modified padding here
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset('assets/statement.png'),
                const SizedBox(height: 40),
                PrimaryButton(
                  text: "Get Started",
                  onPressed: () {
                    print("Primary button tapped!");

                    // Navigator.push(
                    //   context,
                    //   MaterialPageRoute(builder: (context) => GetStarted()),
                    // );
                    Get.off(() => GetStarted());
                  },
                ),
                const SizedBox(height: 20),
                GestureDetector(
                  onTap: () {
                    print("Secondary button tapped!");
                    Get.off(() => LoginScreen());
                  },
                  child: Container(
                    width: double.infinity,
                    height: 60,
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.darkCardBackground : const Color(0xFFFFFFFF),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isDark ? AppColors.darkBorder : const Color(0xFFC9C9C9),
                        width: 2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: isDark ? AppColors.darkShadow : const Color(0xFFE8E8E8),
                          offset: const Offset(0, 4),
                          blurRadius: 0,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        "I already have an account",
                        style: TextStyle(
                          fontFamily: "Look Boys",
                          fontSize: 24,
                          fontWeight: FontWeight.w400,
                          color: isDark ? AppColors.darkOnSurface : const Color(0xFF686868),
                        ),
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ],
    ));
  }
}
