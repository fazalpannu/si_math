import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:si_math/Profile/Home.dart';
import 'package:si_math/Widget/PrimaryButton.dart';
import 'package:flutter/material.dart';

class ProfileComplete extends StatelessWidget {
  const ProfileComplete({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// Fullscreen background image
          Positioned.fill(
            child: Image.asset(
              'assets/ProfileComplete.png',
              fit: BoxFit.cover, // makes it cover entire screen
            ),
          ),

          /// Bottom button with 20 padding
          Positioned(
            bottom: 20,
            left: 20,
            right: 20,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 40),
              child: PrimaryButton(
                text: "Continue to Home",
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => HomeScreen()),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
