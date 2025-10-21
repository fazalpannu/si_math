import 'package:flutter/material.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/route_manager.dart';
import 'package:intl/intl.dart';
import 'package:si_math/Widget/PrimaryButton.dart';

class DailyChallengeScreen extends StatefulWidget {
  const DailyChallengeScreen({Key? key}) : super(key: key);

  @override
  State<DailyChallengeScreen> createState() => _DailyChallengeScreenState();
}

class _DailyChallengeScreenState extends State<DailyChallengeScreen> {
  DateTime selectedDate = DateTime(2024, 10, 17);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(0.0013 * 2 - 1,
                0.5782 * 2 - 1), // Convert percentages to Alignment
            radius: 0.4218, // Approximate size scale (42.18%)
            colors: [
              Color(0xFFEDC6B7), // Start color
              Color(0xFFDB665A), // End color
            ],
            stops: [0.0, 1.0], // Explicit stops for clarity
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 85),
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () {
                    Get.back();
                  },
                ),
                Spacer(
                  flex: 1,
                ),
                Center(
                  child: Text(
                    'Daily Challenge',
                    style: const TextStyle(
                      fontFamily: 'Look Boys',
                      fontSize: 24,
                      fontWeight: FontWeight.w400,
                      fontStyle: FontStyle.normal,
                      height: 1.0, // 100%
                      letterSpacing: 1.44, // 6% of 24px = 0.06 * 24 = 1.44
                      color: Colors.white,
                    ),
                  ),
                ),
                Spacer(
                  flex: 2,
                ),
              ],
            ),
            const SizedBox(height: 10),
            Image.asset(
              'assets/trophy.png',
              height: 120,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 120,
                  width: 120,
                  decoration: const BoxDecoration(
                    color: Colors.yellow,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.emoji_events, size: 60),
                );
              },
            ),
            Image.asset(
              height: 380,
              width: 380,
              'assets/Calender.png',
            ),
            Padding(
                padding: const EdgeInsets.all(16),
                child: PrimaryButton(text: 'Play Now', onPressed: () {})),
          ],
        ),
      ),
    );
  }
}
