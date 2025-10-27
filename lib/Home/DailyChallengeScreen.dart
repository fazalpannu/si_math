import 'package:flutter/material.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/route_manager.dart';
import 'package:intl/intl.dart';
import 'package:si_math/Widget/PrimaryButton.dart';
import 'package:si_math/theme/app_colors.dart';

class DailyChallengeScreen extends StatefulWidget {
  const DailyChallengeScreen({Key? key}) : super(key: key);

  @override
  State<DailyChallengeScreen> createState() => _DailyChallengeScreenState();
}

class _DailyChallengeScreenState extends State<DailyChallengeScreen> {
  DateTime selectedDate = DateTime(2024, 10, 17);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: isDark 
              ? const LinearGradient(
                  colors: [Color(0xFF1F1F1F), Color(0xFF2D2D2D)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                )
              : const RadialGradient(
                  center: Alignment(0.0013 * 2 - 1, 0.5782 * 2 - 1),
                  radius: 0.4218,
                  colors: [
                    Color(0xFFEDC6B7),
                    Color(0xFFDB665A),
                  ],
                  stops: [0.0, 1.0],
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
                const Spacer(flex: 1),
                const Center(
                  child: Text(
                    'Daily Challenge',
                    style: TextStyle(
                      fontFamily: 'Look Boys',
                      fontSize: 24,
                      fontWeight: FontWeight.w400,
                      fontStyle: FontStyle.normal,
                      height: 1.0,
                      letterSpacing: 1.44,
                      color: Colors.white,
                    ),
                  ),
                ),
                const Spacer(flex: 2),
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
