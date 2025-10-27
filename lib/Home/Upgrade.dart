import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/route_manager.dart';
import 'package:si_math/Payment/Payment.dart';
import 'package:si_math/Widget/PrimaryButton.dart';
import 'package:si_math/theme/app_colors.dart';

class UpgradeScreen extends StatelessWidget {
  const UpgradeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      body: Container(
        decoration: isDark
            ? const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                  colors: [
                    Color(0xFF2D2D2D),
                    Color(0xFF1F1F1F),
                  ],
                ),
              )
            : const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                  colors: [
                    Color(0xFFFE781C),
                    Color(0xFFE3D41F),
                  ],
                  transform: GradientRotation(167.99 * (3.1415926535 / 180)),
                ),
              ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 40),
            Padding(
              padding: const EdgeInsets.only(top: 40, right: 10),
              child: Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Image.asset(
                      'assets/close.png',
                    ),
                  ),
                ),
              ),
            ),
            const Spacer(),
            Image.asset('assets/si_math.png'),
            const SizedBox(height: 40),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  _FeatureRow(
                    imagePath: 'assets/headphone.png',
                    title: 'Extra Games',
                  ),
                  const SizedBox(height: 10),
                  _FeatureRow(
                    imagePath: 'assets/infinity.png',
                    title: 'Detailed Reports',
                  ),
                  const SizedBox(height: 10),
                  _FeatureRow(
                    imagePath: 'assets/ad.png',
                    title: '24/7 help & Support',
                  ),
                ],
              ),
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Container(
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkSurface : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      'YEARLY',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: isDark ? AppColors.darkOnSurface : Colors.black,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '70% OFF',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                        color: isDark ? AppColors.darkPrimary : const Color(0xFFCB3D32),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      color: isDark ? AppColors.darkPrimary : const Color(0xFFCB3D32),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: const Center(
                        child: Text(
                          'RS 4,150.00',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: PrimaryButton(
                  text: "Upgrade Now",
                  onPressed: () {
                    Get.to(() => PaymentMethodListScreen());
                  }),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'During the free trial, no money will be charged. Cancel anytime you want. The subscription plan and will automatically yearly renew. By continuing you have accepted our Privacy Policy and Terms of Use.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Mulish',
                  fontSize: 10.01,
                  fontWeight: FontWeight.w500, // 500 = Medium
                  fontStyle: FontStyle
                      .normal, // "Medium" is not a valid style — use normal
                  height: 1.455, // 14.56 / 10.01
                  letterSpacing: 0.46,
                  color: Color(0xFF7D7D7D),
                ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

class _FeatureRow extends StatelessWidget {
  final String imagePath; // Asset image path
  final String title;

  const _FeatureRow({
    required this.imagePath,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.3),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Image.asset(
              imagePath,
              width: 24,
              height: 24,
              fit: BoxFit.contain,
            ),
          ),
        ),
        const SizedBox(width: 16),
        Text(
          title,
          style: const TextStyle(
            fontFamily: 'Look Boys',
            fontSize: 18.2,
            fontWeight: FontWeight.w400, // Regular
            fontStyle: FontStyle.normal,
            height: 1.4, // 25.49 / 18.2 ≈ 1.4
            letterSpacing: 0.09,
            color: Color(0xFFA63C30),
          ),
        ),
      ],
    );
  }
}
