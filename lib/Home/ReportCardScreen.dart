import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/route_manager.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:si_math/theme/app_colors.dart';

class ReportCardScreen extends StatelessWidget {
  const ReportCardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: isDark
              ? const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF1F1F1F), Color(0xFF2D2D2D)],
                )
              : const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF8B3A2C), Color(0xFFB84A3A)],
                ),
        ),
        child: Stack(
          children: [
            // Confetti background effect
            if (!isDark)
              Positioned(
                top: 30,
                left: 0,
                right: 0,
                child: Opacity(
                  opacity: 0.3,
                  child: Wrap(
                    spacing: 20,
                    runSpacing: 20,
                    children: List.generate(
                      20,
                      (index) => Text(
                        index % 3 == 0
                            ? '🎉'
                            : index % 3 == 1
                                ? '✨'
                                : '🎊',
                        style: const TextStyle(fontSize: 24),
                      ),
                    ),
                  ),
                ),
              ),
            Column(
              children: [
                const SizedBox(height: 60),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back,
                            color: Colors.white, size: 28),
                        onPressed: () {
                          Get.back();
                        },
                      ),
                      Expanded(
                        child: Text(
                          'Report Card',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.montserratAlternates(
                            color: const Color(0xFFFFFFFF),
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                            height: 1.0,
                            letterSpacing: 0,
                          ),
                        ),
                      ),
                      const SizedBox(width: 48),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                Center(
                  child: Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      Image.asset(
                        'assets/report.png',
                        height: 140,
                        width: 140,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: 140,
                            width: 140,
                            decoration: BoxDecoration(
                              color: Colors.red[100],
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.emoji_people, size: 80),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.darkSurface : Colors.white,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(30),
                        topRight: Radius.circular(30),
                      ),
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
                            child: Text(
                              'Total',
                              style: GoogleFonts.montserratAlternates(
                                color: isDark ? AppColors.darkOnSurface : const Color(0xFF000000),
                                fontWeight: FontWeight.w700,
                                fontSize: 16,
                                height: 1.0,
                                letterSpacing: 0,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Container(
                              decoration: BoxDecoration(
                                color: isDark ? AppColors.darkScaffold : const Color(0xFFFFF5F0),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Column(
                                children: [
                                  _StatRow(
                                    icon: '⏱️',
                                    label: 'Played Hour',
                                    value: '0h 0m',
                                  ),
                                  Divider(
                                    height: 1,
                                    color: isDark ? AppColors.darkSurfaceVariant : Colors.grey[300],
                                  ),
                                  _StatRow(
                                    icon: '❓',
                                    label: 'Played Question',
                                    value: '0',
                                  ),
                                  Divider(
                                    height: 1,
                                    color: isDark ? AppColors.darkSurfaceVariant : Colors.grey[300],
                                  ),
                                  _StatRow(
                                    icon: '❌',
                                    label: 'Wrong Answer',
                                    value: '0',
                                  ),
                                  Divider(
                                    height: 1,
                                    color: isDark ? AppColors.darkSurfaceVariant : Colors.grey[300],
                                  ),
                                  _StatRow(
                                    icon: '✅',
                                    label: 'Correct Answer',
                                    value: '0',
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: isDark ? AppColors.darkPrimary : const Color(0xFFCB3D32),
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 16),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(Icons.download, color: Colors.white),
                                    const SizedBox(width: 8),
                                    Text(
                                      'Download',
                                      style: GoogleFonts.montserratAlternates(
                                        color: const Color(0xFFFFFFFF),
                                        fontWeight: FontWeight.w700,
                                        fontSize: 16,
                                        height: 1.0,
                                        letterSpacing: 0,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Center(
                              child: Text(
                                'Or share with',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: isDark ? AppColors.darkOnSurfaceVariant : Colors.grey,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: SizedBox(
                              width: double.infinity,
                              child: OutlinedButton(
                                onPressed: () {},
                                style: OutlinedButton.styleFrom(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 14),
                                  side: BorderSide(
                                    color: isDark ? AppColors.darkPrimary : const Color(0xFFCB3D32),
                                    width: 2,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.share,
                                      color: isDark ? AppColors.darkPrimary : const Color(0xFFCB3D32),
                                      size: 20,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      'Share it o Whatsapp',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: isDark ? AppColors.darkPrimary : const Color(0xFFCB3D32),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 30),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatRow extends StatelessWidget {
  final String icon;
  final String label;
  final String value;

  const _StatRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Text(icon, style: const TextStyle(fontSize: 24)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: GoogleFonts.montserratAlternates(
                color: isDark ? AppColors.darkOnSurface : const Color(0xFF000000),
                fontWeight: FontWeight.w500,
                fontSize: 14,
                height: 1.0,
                letterSpacing: 0,
              ),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: isDark ? AppColors.darkOnSurface : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
