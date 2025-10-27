import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:si_math/theme/app_colors.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final String? svgIconPath;
  final VoidCallback onPressed;

  const CustomButton({
    Key? key,
    required this.text,
    this.svgIconPath,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 313,
        height: 60,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCardBackground : Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: isDark ? AppColors.darkShadow : AppColors.lightShadow,
              offset: const Offset(0, 4),
              blurRadius: 1,
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (svgIconPath != null) ...[
              SvgPicture.asset(
                svgIconPath!,
                width: 22,
                height: 22,
                colorFilter: ColorFilter.mode(
                  isDark ? AppColors.darkOnSurface : AppColors.lightOnSurface,
                  BlendMode.srcIn,
                ),
              ),
              const SizedBox(width: 10),
            ],
            Text(
              text,
              style: TextStyle(
                fontFamily: "Look Boys",
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: isDark ? AppColors.darkOnSurface : AppColors.lightOnSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
