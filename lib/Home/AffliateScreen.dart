import 'package:flutter/material.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/route_manager.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:si_math/theme/app_colors.dart';

class LetsDoAffiliateScreen extends StatelessWidget {
  const LetsDoAffiliateScreen({Key? key}) : super(key: key);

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
          "Let's Do Affiliate",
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
              'assets/affliate.png',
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
          Text(
            'Your Referral Code',
            style: TextStyle(
              fontSize: 14, 
              color: isDark ? AppColors.darkOnSurfaceVariant : Colors.grey,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: isDark ? AppColors.darkSurfaceVariant : Colors.grey[300]!,
                    ),
                    borderRadius: BorderRadius.circular(8),
                    color: isDark ? AppColors.darkSurface : Colors.transparent,
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Center(
                    child: Text(
                      'RTGU6456',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: isDark ? AppColors.darkPrimary : const Color(0xFFCB3D32),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Container(
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkPrimary : const Color(0xFFCB3D32),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: IconButton(
                  icon: const Icon(Icons.copy, color: Colors.white),
                  onPressed: () {},
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1E88E5),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Salesperson Access',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Container(
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkSurface : const Color(0xFFFFE5DC),
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text('💰', style: TextStyle(fontSize: 32)),
                    const SizedBox(width: 12),
                    Text(
                      'How Its Works',
                      style: GoogleFonts.montserratAlternates(
                        color: const Color(0xFF000000), // #000000
                        fontWeight: FontWeight.w700, // Bold (700)
                        fontSize: 16, // 16px
                        height: 1.0, // line-height: 100%
                        letterSpacing: 0, // 0px
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  '1. Share Your Code with Friends',
                  style: GoogleFonts.montserratAlternates(
                    color: const Color(0xFF000000), // #000000
                    fontWeight: FontWeight.w500, // Bold (700)
                    fontSize: 14, // 16px
                    height: 1.0, // line-height: 100%
                    letterSpacing: 0, // 0px
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '2. Tey Sign up using your code',
                  style: GoogleFonts.montserratAlternates(
                    color: const Color(0xFF000000), // #000000
                    fontWeight: FontWeight.w500, // Bold (700)
                    fontSize: 14, // 16px
                    height: 1.0, // line-height: 100%
                    letterSpacing: 0, // 0px
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '3. You both earn 100 XP!',
                  style: GoogleFonts.montserratAlternates(
                    color: const Color(0xFF000000), // #000000
                    fontWeight: FontWeight.w500, // Bold (700)
                    fontSize: 14, // 16px
                    height: 1.0, // line-height: 100%
                    letterSpacing: 0, // 0px
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Share Via',
            style: TextStyle(
              fontSize: 14, 
              color: isDark ? AppColors.darkOnSurfaceVariant : Colors.grey,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _SocialButton(
                icon: Icons.message,
                label: 'WhatsApp',
                color: Colors.green,
              ),
              _SocialButton(
                icon: Icons.facebook,
                label: 'Facebook',
                color: Colors.blue,
              ),
              _SocialButton(
                icon: Icons.music_video,
                label: 'TikTok',
                color: Colors.black,
              ),
              _SocialButton(
                icon: Icons.send,
                label: 'Telegram',
                color: Colors.blue,
              ),
            ],
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _SocialButton({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: color.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 28),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }
}
