import 'dart:math';

// import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/route_manager.dart';
import 'package:si_math/Auth/FirebaseAuth.dart';
import 'package:si_math/Auth/SignIn.dart';
import 'package:si_math/Auth/SignUp.dart';
import 'package:si_math/Profile/Home.dart';
import 'package:si_math/Widget/Button.dart';
import 'package:si_math/theme/app_colors.dart';

class GetStarted extends StatelessWidget {
  GetStarted({super.key});
  // final FirebaseAuthService authService = FirebaseAuthService();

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
              fit: BoxFit.cover, child: Image.asset('assets/getstart.png')),
        ),

        /// Foreground content (centered)
        Align(
          alignment: Alignment.center,
          child: Padding(
            padding: const EdgeInsets.only(
                top: 440, left: 20, right: 20, bottom: 22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomButton(
                  text: 'Sign in with IOS',
                  onPressed: () {
                    // Handle button press
                  },
                  svgIconPath: 'assets/apple.svg',
                ),
                const SizedBox(height: 20),
                CustomButton(
                  text: 'Continue with email',
                  onPressed: () async {
                    // UserCredential? result =
                    //     await authService.signInWithGoogle();
                    // if (result != null) {
                    //   Get.offAll(() => HomeScreen());
                    //   // Handle button press
                    // } else {
                    //   ScaffoldMessenger.of(context).showSnackBar(
                    //     SnackBar(content: Text('Google Sign-In failed')),
                    //   );
                    // }
                  },
                  svgIconPath: 'assets/mail.svg',
                ),
                const SizedBox(height: 20),
                CustomButton(
                  text: 'Join using Facebook',
                  onPressed: () {
                    Get.off(() => LoginScreen());
                  },
                  svgIconPath: 'assets/facebook.svg',
                ),
                const SizedBox(height: 20),
                CustomButton(
                  text: 'Register with Phone Number',
                  onPressed: () async {
                    // UserCredential? result =
                    //     await authService.signInWithPhoneNumber('123456');
                    // if (result != null) {
                    //   Get.offAll(() => HomeScreen());
                    //   // Handle button press
                    // } else {
                    //   ScaffoldMessenger.of(context).showSnackBar(
                    //     SnackBar(content: Text('Phone Sign-In failed')),
                    //   );
                    // }
                    // Handle button press
                  },
                  svgIconPath: 'assets/call.svg',
                ),
                const SizedBox(height: 50),
                Text(
                  "Don't have an account yet?",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: "Montserrat Alternates",
                    fontWeight: FontWeight.w400,
                    fontStyle: FontStyle.normal,
                    fontSize: 14,
                    height: 1.0,
                    letterSpacing: 0.06 * 14,
                    color: isDark ? AppColors.darkOnSurface : const Color(0xFF616161),
                  ),
                ),
                const SizedBox(height: 5),
                InkWell(
                  onTap: () {
                    Get.off(() => SignUp());
                  },
                  child: Text(
                    "Register Now",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: "Look Boys",
                      fontWeight: FontWeight.w400,
                      fontStyle: FontStyle.normal,
                      fontSize: 14,
                      height: 1.0,
                      letterSpacing: 0.06 * 14,
                      color: isDark ? AppColors.darkPrimary : const Color(0xFFE36254),
                      decoration: TextDecoration.underline,
                      decorationStyle: TextDecorationStyle.solid,
                      decorationColor: isDark ? AppColors.darkPrimary : const Color(0xFFE36254),
                      decorationThickness: 1.0,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ));
  }
}
