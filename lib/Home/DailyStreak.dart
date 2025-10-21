import 'package:flutter/material.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/route_manager.dart';

class DayStreakScreen extends StatelessWidget {
  const DayStreakScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFFFFF),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () {
            Get.back();
          },
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Column(
          children: [
            const SizedBox(height: 40),
            Center(
              child: Image.asset(
                'assets/fire.png',
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 120,
                    width: 120,
                    decoration: BoxDecoration(
                      color: Colors.red[100],
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.local_fire_department,
                        size: 80, color: Colors.red),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              '120',
              style: TextStyle(
                fontFamily: 'Roboto', // or custom font if needed
                fontSize: 44, // assuming display/small is 44px
                fontWeight: FontWeight.w700,
                fontStyle: FontStyle.normal,
                height: 1.0,
                letterSpacing: 0.0,
                color: Color(0xFFCF4233),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Day Streak',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                    height:
                        24 / Theme.of(context).textTheme.titleMedium!.fontSize!,
                    letterSpacing: 0.15,
                    color: Color(0xFF848484),
                  ),
            ),
            const SizedBox(height: 40),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey[300]!),
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun']
                        .map((day) => Column(
                              children: [
                                Text(
                                  day,
                                  style: TextStyle(
                                    fontFamily: 'M3/family/Title',
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14.29,
                                    height: 21.43 / 14.29,
                                    letterSpacing: 0.13,
                                    color: Color(0xFF000000),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Container(
                                  width: 32,
                                  height: 32,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFCB3D32),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: const Center(
                                    child: Icon(
                                      Icons.check,
                                      color: Colors.white,
                                      size: 20,
                                    ),
                                  ),
                                ),
                              ],
                            ))
                        .toList(),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Increase if you practice every day and will return to zero if you skip a day!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'M3/family/Title',
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      height: 1.0,
                      letterSpacing: 0.0,
                      color: Color(0xFF3F3F46),
                    ),
                  ),
                ],
              ),
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFCB3D32),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Continue',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
