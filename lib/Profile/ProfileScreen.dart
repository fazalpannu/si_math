import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/route_manager.dart';
import 'package:si_math/Profile/Profile.dart';
import 'package:si_math/Profile/Setting.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFFFFF),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Spacer(),
              Center(
                child: Stack(
                  children: [
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.person, size: 60),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFFCB3D32),
                          shape: BoxShape.circle,
                        ),
                        padding: const EdgeInsets.all(4),
                        child: const Icon(Icons.edit,
                            color: Colors.white, size: 20),
                      ),
                    ),
                  ],
                ),
              ),
              Spacer(),
              InkWell(
                  onTap: () {
                    Get.to(() => SettingsScreen());
                  },
                  child: Image.asset('assets/setting.png')),
            ],
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.only(right: 50),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Text(
                  'Lisa',
                  style: TextStyle(
                    fontFamily: 'MontserratAlternates',
                    fontSize: 30,
                    fontWeight: FontWeight.w700, // or FontWeight.bold
                    fontStyle: FontStyle.normal, // Only use italic if needed
                    height: 1.0, // line-height = 100% → height = 1.0
                    letterSpacing: 0.0,
                    color: Color(
                        0xFF27272A), // or use a Theme color if using var(--Neutral-On-Surface)
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.only(right: 30),
            child: InkWell(
              onTap: () {
                // Navigate to edit profile screen
                Get.to(() => ProfileForm());
              },
              child: Image.asset('assets/editProfile.png'),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Your Statistics',
            style: TextStyle(
              fontFamily: 'MontserratAlternates',
              fontSize: 20.0,
              fontWeight: FontWeight.w700, // 700 = bold
              fontStyle: FontStyle.normal, // "Bold" is not a valid fontStyle
              height: 1.2745, // 25.49px line-height / 20px font-size = 1.2745
              letterSpacing: 0.09, // In Flutter: unit is in logical pixels
              color: Colors.black, // Add this if color is defined
            ),
          ),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            children: [
              StatCard(
                icon: '🔥',
                title: '3',
                subtitle: 'Day Streak',
                bgColor: const Color(0xFFFFF0DC),
              ),
              StatCard(
                icon: '📊',
                title: '10',
                subtitle: 'Report Card',
                bgColor: const Color(0xFFFFE5E5),
              ),
              StatCard(
                icon: '🎯',
                title: '10',
                subtitle: 'Top 3 Finishes',
                bgColor: const Color(0xFFE8E5F5),
              ),
              StatCard(
                icon: '⚡',
                title: '1432',
                subtitle: 'Total Lifetime XP',
                bgColor: const Color(0xFFFFF5DC),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Text(
            'XP Badge',
            style: TextStyle(
              fontFamily: 'MontserratAlternates',
              fontSize: 20.0,
              fontWeight: FontWeight.w700, // 700 = bold
              fontStyle: FontStyle.normal, // "Bold" is not a valid fontStyle
              height: 1.2745, // 25.49px line-height / 20px font-size = 1.2745
              letterSpacing: 0.09, // In Flutter: unit is in logical pixels
              color: Colors.black, // Add this if color is defined
            ),
          ),
          const SizedBox(height: 12),
          Image.asset('assets/Graph.png'),
          // const SizedBox(height: 24),
          // const Text(
          //   'My Achievement',
          //   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          // ),
          // const SizedBox(height: 12),
          // AchievementCard(
          //   icon: '🧩',
          //   title: 'Solve Puzzle',
          //   description: 'Get 5000 XP in this month to get achievement',
          //   progress: 20,
          //   total: 40,
          //   bgColor: const Color(0xFFE5F5E5),
          // ),
          // const SizedBox(height: 12),
          // AchievementCard(
          //   icon: '🧠',
          //   title: 'Solve Puzzle',
          //   description: 'Get 5000 XP in this month to get achievement',
          //   progress: 20,
          //   total: 40,
          //   bgColor: const Color(0xFFFFE5F5),
          // ),
          // const SizedBox(height: 12),
          // AchievementCard(
          //   icon: '⚔️',
          //   title: 'Solve Puzzle',
          //   description: 'Get 5000 XP in this month to get achievement',
          //   progress: 20,
          //   total: 40,
          //   bgColor: const Color(0xFFFFF5E5),
          // ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class StatCard extends StatelessWidget {
  final String icon;
  final String title;
  final String subtitle;
  final Color bgColor;

  const StatCard({
    Key? key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.bgColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(icon, style: const TextStyle(fontSize: 28)),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class AchievementCard extends StatelessWidget {
  final String icon;
  final String title;
  final String description;
  final int progress;
  final int total;
  final Color bgColor;

  const AchievementCard({
    Key? key,
    required this.icon,
    required this.title,
    required this.description,
    required this.progress,
    required this.total,
    required this.bgColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(icon, style: const TextStyle(fontSize: 28)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '$progress/$total',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFCB3D32),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress / total,
              minHeight: 4,
              backgroundColor: Colors.grey[300],
              valueColor:
                  const AlwaysStoppedAnimation<Color>(Color(0xFFCB3D32)),
            ),
          ),
        ],
      ),
    );
  }
}
