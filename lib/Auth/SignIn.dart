// import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/route_manager.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:si_math/Auth/FirebaseAuth.dart';
import 'package:si_math/Auth/SignUp.dart';
import 'package:si_math/Profile/Home.dart';
import 'package:si_math/Widget/PrimaryButton.dart';
import 'package:si_math/Widget/TextField.dart'; // only if you use SVGs

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  // final FirebaseAuthService authService = FirebaseAuthService();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true, // 👈 importantF
      backgroundColor: const Color(0xFFE65C4F), // reddish background
      bottomNavigationBar: Container(
        height: 20,
        color: Colors.white,
      ),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 30),

            // 🦊 Illustration / Image
            Image.asset(
              "assets/mascot.png", // replace with your illustration
            ),
            // White rounded container
            Expanded(
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.only(top: 20),
                padding: const EdgeInsets.all(24),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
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
                        "Login to your account",
                        style: TextStyle(
                          fontFamily: "Look Boys",
                          fontSize: 28,
                          fontWeight: FontWeight.w400,
                          color: const Color(0xFFE65C4F),
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    // Email
                    Text(
                      "Email",
                      style: GoogleFonts.firaSans(
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFFE65C4F),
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
                        color: const Color(0xFFE65C4F),
                      ),
                    ),
                    const SizedBox(height: 4),
                    CustomTextField(
                      hintText: "Enter your password",
                      obscureText: true,
                      controller: _passwordController,
                    ),
                    const SizedBox(height: 70),

                    // Sign In Button
                    PrimaryButton(
                        text: "Sign In",
                        onPressed: () async {
                          Get.offAll(() => HomeScreen());
                          // UserCredential? result =
                          //     await authService.signInWithEmailAndPassword(
                          //         _emailController.text,
                          //         _passwordController.text);
                          // if (result != null) {
                          //   Get.offAll(() => HomeScreen());
                          //   // Navigator.push(
                          //   //   context,
                          //   //   MaterialPageRoute(builder: (context) => SignUp()),
                          //   // );                          Get.offAll(() => SignUp());
                          // } else {
                          //   // Sign-in failed, show an error message
                          //   ScaffoldMessenger.of(context).showSnackBar(
                          //     const SnackBar(
                          //       content: Text(
                          //           'Failed to sign in. Please check your credentials.'),
                          //     ),
                          //   );
                          // }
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
