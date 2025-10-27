// import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/route_manager.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:si_math/Auth/FirebaseAuth.dart';
import 'package:si_math/Profile/Language.dart';
import 'package:si_math/Widget/PrimaryButton.dart';
import 'package:si_math/Widget/TextField.dart';
import 'package:si_math/theme/app_colors.dart';

class SignUp extends StatelessWidget {
  SignUp({super.key});
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  // final FirebaseAuthService authService = FirebaseAuthService();
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: isDark ? AppColors.darkPrimary : const Color(0xFFE65C4F),
      bottomNavigationBar: Container(
        height: 20,
        color: isDark ? AppColors.darkSurface : Colors.white,
      ),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 30),

            // 🦊 Illustration / Image
            Image.asset(
              "assets/mascot.png",
            ),
            // Container
            Expanded(
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.only(top: 20),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkSurface : Colors.white,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(32),
                    topRight: Radius.circular(32),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Center(
                      child: Text(
                        "Create your account",
                        style: TextStyle(
                          fontFamily: "Look Boys",
                          fontSize: 28,
                          fontWeight: FontWeight.w400,
                          color: isDark ? AppColors.darkPrimary : const Color(0xFFE65C4F),
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),
                    Text(
                      "Name",
                      style: GoogleFonts.firaSans(
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                        color: isDark ? AppColors.darkPrimary : const Color(0xFFE65C4F),
                      ),
                    ),
                    const SizedBox(height: 4),
                    CustomTextField(
                      hintText: "Enter your name",
                      controller: _nameController,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 20),
                    // Email
                    Text(
                      "Email",
                      style: GoogleFonts.firaSans(
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                        color: isDark ? AppColors.darkPrimary : const Color(0xFFE65C4F),
                      ),
                    ),
                    const SizedBox(height: 4),
                    CustomTextField(
                      hintText: "Enter your email",
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 20),

                    // Password
                    Text(
                      "Password",
                      style: GoogleFonts.firaSans(
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                        color: isDark ? AppColors.darkPrimary : const Color(0xFFE65C4F),
                      ),
                    ),
                    const SizedBox(height: 4),
                    CustomTextField(
                      hintText: "Enter your password",
                      obscureText: true,
                      controller: _passwordController,
                    ),
                    const SizedBox(height: 30),

                    // Sign In Button
                    PrimaryButton(
                        text: "Sign up",
                        onPressed: () async {
                          Get.offAll(() => Language());
                          // UserCredential? result =
                          //     await authService.createUserWithEmailAndPassword(
                          //         _nameController.text,
                          //         _emailController.text,
                          //         _passwordController.text);
                          // if (result != null) {
                          //   // Registration successful, navigate to Language screen
                          //   // Navigator.push(
                          //   //   context,
                          //   //   MaterialPageRoute(
                          //   //       builder: (context) => Language()),
                          //   // );
                          //   Get.offAll(() => Language());
                          // } else {
                          //   // Registration failed, show an error message
                          //   ScaffoldMessenger.of(context).showSnackBar(
                          //     SnackBar(
                          //       content: Text(
                          //           'Registration failed. Please try again.'),
                          //     ),
                          //   );
                          // }
                          // Navigator.push(
                          //   context,
                          //   MaterialPageRoute(builder: (context) => Language()),
                          // );
                        })
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
