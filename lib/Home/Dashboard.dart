import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/route_manager.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:si_math/Home/DailyChallengeScreen.dart';
import 'package:si_math/Home/DailyMissionScreen.dart';
import 'package:si_math/Home/DailyStreak.dart';
import 'package:si_math/Home/KuMath.dart';
import 'package:si_math/Home/Lesson.dart';
import 'package:si_math/Home/ReferFriend.dart';
import 'package:si_math/Home/ReportCardScreen.dart';
import 'package:si_math/Home/SearchScreen.dart';
import 'package:si_math/Home/Upgrade.dart';
import 'package:si_math/Profile/ProfileScreen.dart';
import 'package:si_math/Widget/InviteFriend.dart';
import 'package:si_math/theme/app_colors.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  void _showInviteModal(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => const InviteFriendsModal(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: isDark ? AppColors.darkScaffold : const Color(0xFFFFFFFF),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  const CircleAvatar(
                    radius: 24,
                    backgroundImage: NetworkImage(
                      'https://i.pravatar.cc/150?img=5',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Welcome back!',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: isDark ? AppColors.darkOnSurfaceSecondary : Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Alex John',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: isDark ? AppColors.darkOnSurface : Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Image.asset(
                    "assets/notification.png", // replace with your illustration
                  ),
                  InkWell(
                    onTap: () {
                      Get.to(() => UpgradeScreen());
                      // Handle settings tap
                    },
                    child: Image.asset(
                      "assets/crown.png", // replace with your illustration
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Search Bar
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkSurface : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: isDark 
                      ? Border.all(color: AppColors.darkSurfaceVariant, width: 1)
                      : null,
                  boxShadow: [
                    BoxShadow(
                      color: isDark 
                          ? Colors.black.withOpacity(0.3)
                          : Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: TextField(
                  style: TextStyle(
                    fontFamily: 'Montserrat Alternates',
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                    height: 1.0,
                    letterSpacing: 0.0,
                    color: isDark ? AppColors.darkOnSurface : Colors.black,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Search now...',
                    border: InputBorder.none,
                    icon: Icon(
                      Icons.search, 
                      color: isDark ? AppColors.darkOnSurfaceVariant : Colors.grey,
                    ),
                    hintStyle: TextStyle(
                      color: isDark ? AppColors.darkOnSurfaceVariant : Colors.grey,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              Text(
                'Choose Learning Method',
                style: GoogleFonts.roboto(
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                  height: 1.0,
                  letterSpacing: 0.0,
                  color: isDark ? AppColors.darkOnSurface : Colors.black,
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () => Get.to(() => const LessonNavigator()),
                    child: Image.asset(
                      "assets/singa.png", // replace with your illustration
                    ),
                  ),
                  InkWell(
                    onTap: () => Get.to(() => const ScreenNavigator()),
                    child: Image.asset(
                      "assets/kumon.png", // replace with your illustration
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Statistics Section

              GestureDetector(
                onTap: () => Get.to(() => ReferAFriendScreen()),
                child: Container(
                  width: double
                      .infinity, // forces to take all available horizontal space
                  child: Image.asset(
                    "assets/invitefriend.png",
                    fit: BoxFit.cover, // maintains aspect ratio
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Your Progress',
                style: GoogleFonts.roboto(
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                  height: 1.0,
                  letterSpacing: 0.0,
                  color: isDark ? AppColors.darkOnSurface : Colors.black,
                ),
              ),
              const SizedBox(height: 16), // Statistics Cards Grid
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.6,
                children: [
                  InkWell(
                    onTap: () => Get.to(() => DayStreakScreen()),
                    child: _buildStatCard(
                      '3',
                      'Day Streak',
                      '🔥',
                      const Color(0xFFFFEBD1),
                    ),
                  ),
                  InkWell(
                    onTap: () => Get.to(() => const ReportCardScreen()),
                    child: _buildStatCard(
                      '10',
                      'Report Card',
                      '📅',
                      const Color(0xFFFFD6E8),
                    ),
                  ),
                  InkWell(
                    onTap: () => Get.to(() => const DailyMissionScreen()),
                    child: _buildStatCard(
                      '10',
                      'Daily Challenges',
                      '🎯',
                      const Color(0xFFE6D9FF),
                    ),
                  ),
                  InkWell(
                    // onTap: () {
                    //   Get.to(ProfileScreen());
                    // },
                    child: _buildStatCard(
                      '1432',
                      'Total Lifetime XP',
                      '⚡',
                      const Color(0xFFFFFACD),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Invite Friends Card

              // Popular Lessons Section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Popular lessons',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: isDark ? AppColors.darkOnSurface : Colors.black,
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      'See All',
                      style: TextStyle(
                        color: isDark ? AppColors.darkPrimary : null,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Lesson Cards
              SizedBox(
                height: 200,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _buildLessonCard(
                      'Addition beginner...',
                      'https://images.unsplash.com/photo-1509869175650-a1d97972541a?w=400',
                    ),
                    const SizedBox(width: 12),
                    _buildLessonCard(
                      'Learn Shapes',
                      'https://images.unsplash.com/photo-1503454537195-1dcabb73ffb9?w=400',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 80),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(
    String value,
    String label,
    String emoji,
    Color bgColor, {
    String? subtitle,
  }) {
    return Builder(
      builder: (context) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        
        return Container(
          padding: const EdgeInsets.all(16),
          height: 30,
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkSurface : bgColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    emoji,
                    style: const TextStyle(fontSize: 28),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(width: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: isDark ? AppColors.darkOnSurface : Colors.black,
                      ),
                    ),
                  ],
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(left: 8),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      value,
                      style: GoogleFonts.roboto(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                        height: 1.0,
                        letterSpacing: 0.0,
                        color: isDark ? AppColors.darkOnSurface : Colors.black,
                      ),
                    ),
                    Text(
                      label,
                      style: GoogleFonts.roboto(
                        fontWeight: FontWeight.w400,
                        fontStyle: FontStyle.normal,
                        fontSize: 12,
                        height: 1.0,
                        letterSpacing: 0.0,
                        color: isDark ? AppColors.darkOnSurfaceVariant : const Color(0xFF848484),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }
    );
  }

  Widget _buildLessonCard(
    String title,
    String imageUrl, {
    String subtitle = 'UX Design s',
    String time = '8h 30min',
    String rating = '4.8',
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        final screenWidth = MediaQuery.of(context).size.width;

        // Since height = 200, keep things proportional
        double cardWidth = screenWidth * 0.6; // takes ~60% of screen width
        double imageHeight = 110; // fixed height fits within 200
        double fontSizeSmall = screenWidth * 0.032;
        double fontSizeMedium = screenWidth * 0.036;

        return InkWell(
          onTap: () => Get.to(() => const SearchScreen()),
          child: Container(
            width: cardWidth,
            margin: const EdgeInsets.only(bottom: 4),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkSurface : Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: isDark 
                      ? Colors.black.withOpacity(0.3)
                      : Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Image section
                ClipRRect(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(12)),
                  child: Image.network(
                    imageUrl,
                    height: imageHeight,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      height: imageHeight,
                      color: Colors.grey[300],
                      child: const Icon(Icons.image),
                    ),
                  ),
                ),

                // Text content section
                Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: screenWidth * 0.03, vertical: 6),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: fontSizeMedium,
                          fontWeight: FontWeight.w600,
                          color: isDark ? AppColors.darkOnSurface : Colors.black,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),

                      // Subtitle
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: fontSizeSmall,
                          fontWeight: FontWeight.w500,
                          color: isDark ? AppColors.darkOnSurfaceVariant : Colors.grey[700],
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),

                      const SizedBox(height: 4),

                      // Time and Rating
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: isDark 
                                  ? AppColors.darkSurfaceVariant 
                                  : const Color(0xFFFDF4F3),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              time,
                              style: TextStyle(
                                color: isDark 
                                    ? AppColors.darkPrimary 
                                    : const Color(0xFFCF4233),
                                fontFamily: 'Roboto',
                                fontWeight: FontWeight.w400,
                                fontSize: fontSizeSmall,
                                height: 1.2,
                              ),
                            ),
                          ),
                          Row(
                            children: [
                              const Icon(
                                Icons.star,
                                color: Color(0xFFFFC107),
                                size: 14,
                              ),
                              const SizedBox(width: 2),
                              Text(
                                rating,
                                style: TextStyle(
                                  color: const Color(0xFFAEAEAE),
                                  fontFamily: 'Roboto',
                                  fontWeight: FontWeight.w500,
                                  fontSize: fontSizeSmall,
                                  height: 1.2,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// Invite Friends Modal
