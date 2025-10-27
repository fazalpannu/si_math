import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/route_manager.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:si_math/Home/AffliateScreen.dart';
import 'package:si_math/Widget/PrimaryButton.dart';
import 'package:si_math/theme/app_colors.dart';

class ReferAFriendScreen extends StatelessWidget {
  const ReferAFriendScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: isDark ? AppColors.darkScaffold : const Color(0xFFFFFFFF),
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back, 
            color: isDark ? AppColors.darkOnSurface : Colors.black87,
          ),
          onPressed: () {
            Get.back();
          },
        ),
        title: Text(
          'Refer a Friend',
          style: GoogleFonts.montserratAlternates(
            fontWeight: FontWeight.w700,
            fontSize: 25.49,
            height: 32.77 / 25.49,
            letterSpacing: 0.09,
            color: isDark ? AppColors.darkOnSurface : const Color(0xFF27272A),
          ),
        ),
        centerTitle: true,
        backgroundColor: isDark ? AppColors.darkSurface : Colors.white,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 20),
          Center(
            child: Image.asset(
              'assets/refer.png',
              height: 150,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 150,
                  width: 150,
                  decoration: BoxDecoration(
                    color: Colors.red[100],
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.emoji_people, size: 80),
                );
              },
            ),
          ),
          const SizedBox(height: 30),
          Row(
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkSurface : const Color(0xFFFFE5DC),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(
                        'Your Friend gets',
                        style: TextStyle(
                          fontSize: 12, 
                          color: isDark ? AppColors.darkOnSurfaceVariant : Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '💰 25 points',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: isDark ? AppColors.darkOnSurface : Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkSurface : const Color(0xFFFFE5DC),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(
                        'You get',
                        style: TextStyle(
                          fontSize: 12, 
                          color: isDark ? AppColors.darkOnSurfaceVariant : Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '💰 100 points',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: isDark ? AppColors.darkOnSurface : Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            'Invite a friend. Get a free stock.',
            style: GoogleFonts.montserratAlternates(
              color: const Color(0xFF000000), // #000000
              fontWeight: FontWeight.w700, // Bold (700)
              fontSize: 16, // 16px
              height: 1.0, // line-height: 100%
              letterSpacing: 0, // 0px
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Invite friends to SiMath. Once they sign up, you\'ll both get a points.',
            style: GoogleFonts.montserratAlternates(
              color: const Color(0xFF000000), // #000000
              fontWeight: FontWeight.w500, // Bold (700)
              fontSize: 14, // 16px
              height: 1.0, // line-height: 100%
              letterSpacing: 0, // 0px
            ),
          ),
          const SizedBox(height: 24),
          _BenefitRow(
            icon: '✨',
            title: '100% chance to get a free points',
            description:
                'Each time a friend signs up, you\'ll both get a points.',
          ),
          const SizedBox(height: 16),
          _BenefitRow(
            icon: '🍎',
            title: 'Get Apple or Facebook',
            description: 'You have a 1 in 250 chance of getting',
          ),
          const SizedBox(height: 32),
          PrimaryButton(
              text: 'Invite friend',
              onPressed: () {
                Get.to(() => const LetsDoAffiliateScreen());
              }),
          const SizedBox(height: 12),
          Center(
            child: Text(
              'Or share with',
              style: TextStyle(
                fontSize: 12, 
                color: isDark ? AppColors.darkOnSurfaceVariant : Colors.grey,
              ),
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              side: BorderSide(
                color: isDark ? AppColors.darkPrimary : const Color(0xFFCB3D32),
              ),
            ),
            child: Text(
              '📋 Copy Invite Link',
              style: TextStyle(
                fontSize: 16,
                color: isDark ? AppColors.darkPrimary : const Color(0xFFCB3D32),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}

class _BenefitRow extends StatelessWidget {
  final String icon;
  final String title;
  final String description;

  const _BenefitRow({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(icon, style: const TextStyle(fontSize: 24)),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.montserratAlternates(
                  color: const Color(0xFF000000), // #000000
                  fontWeight: FontWeight.w700, // Bold (700)
                  fontSize: 16, // 16px
                  height: 1.0, // line-height: 100%
                  letterSpacing: 0, // 0px
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: GoogleFonts.montserratAlternates(
                  color: const Color(0xFF3F3F46), // #000000
                  fontWeight: FontWeight.w500, // Bold (700)
                  fontSize: 14, // 16px
                  height: 1.0, // line-height: 100%
                  letterSpacing: 0, // 0px
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
