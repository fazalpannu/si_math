import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/route_manager.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:si_math/Home/DailyChallengeScreen.dart';
import 'package:si_math/Widget/PrimaryButton.dart';
import 'package:si_math/theme/app_colors.dart';

class DailyMissionScreen extends StatelessWidget {
  const DailyMissionScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: isDark ? AppColors.darkScaffold : const Color(0xFFFFFFFF),
      appBar: AppBar(
        title: Text(
          'Daily Mission Update',
          style: GoogleFonts.montserratAlternates(
            fontWeight: FontWeight.w700,
            fontSize: 20,
            height: 32.77 / 20,
            letterSpacing: 0.09,
            color: isDark ? AppColors.darkOnSurface : const Color(0xFF27272A),
          ),
        ),
        backgroundColor: isDark ? AppColors.darkSurface : Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back, 
            color: isDark ? AppColors.darkOnSurface : Colors.black87,
          ),
          onPressed: () {
            Get.back();
          },
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 30),
          MissionCard(
            icon: '🔥',
            title: '3 Days Streak',
            description:
                'Keep your learning streak alive by practicing every day.',
            progress: 12,
            total: 40,
            borderColor: isDark ? AppColors.darkPrimary.withOpacity(0.3) : const Color(0xFFFFE5DC),
          ),
          const SizedBox(height: 12),
          InkWell(
            onTap: () {
              Get.to(const DailyChallengeScreen());
            },
            child: MissionCard(
              icon: '📅',
              title: 'Daily challenge',
              description:
                  'Complete a new math challenge each day to earn bonus.',
              progress: 1,
              total: 1,
              borderColor: isDark ? AppColors.darkPrimary.withOpacity(0.3) : const Color(0xFFE5D8DC),
            ),
          ),
          const SizedBox(height: 12),
          MissionCard(
            icon: '🎯',
            title: 'Get 2 perfect lesson',
            description:
                'Reach the top by finishing levels with perfect scores.',
            progress: 0,
            total: 2,
            borderColor: isDark ? AppColors.darkPrimary.withOpacity(0.3) : const Color(0xFFE8D8DC),
          ),
          const SizedBox(height: 12),
          MissionCard(
            icon: '⚡',
            title: 'Total Lifetime XP',
            description:
                'Track your total experience points earned from all lessons.',
            progress: 20,
            total: 40,
            borderColor: isDark ? AppColors.darkPrimary.withOpacity(0.3) : const Color(0xFFFFF0DC),
          ),
          const SizedBox(height: 30),
          PrimaryButton(
              text: 'Invite friend',
              onPressed: () {
                // Implement invite friend functionality
              }),
        ],
      ),
    );
  }
}

class MissionCard extends StatelessWidget {
  final String icon;
  final String title;
  final String description;
  final int progress;
  final int total;
  final Color borderColor;

  const MissionCard({
    Key? key,
    required this.icon,
    required this.title,
    required this.description,
    required this.progress,
    required this.total,
    required this.borderColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: borderColor, width: 2),
        borderRadius: BorderRadius.circular(12),
        color: isDark ? AppColors.darkSurface : Colors.transparent,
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
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: isDark ? AppColors.darkOnSurface : Colors.black,
                      ),
                    ),
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 12,
                        color: isDark ? AppColors.darkOnSurfaceVariant : Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '$progress/$total',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: isDark ? AppColors.darkPrimary : const Color(0xFFCB3D32),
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
              backgroundColor: isDark ? AppColors.darkSurfaceVariant : Colors.grey[300],
              valueColor: AlwaysStoppedAnimation<Color>(
                isDark ? AppColors.darkPrimary : const Color(0xFFCB3D32)
              ),
            ),
          ),
        ],
      ),
    );
  }
}
