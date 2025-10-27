import 'package:flutter/material.dart';
import 'package:si_math/theme/app_colors.dart';

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const PrimaryButton({
    Key? key,
    required this.text,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: double.infinity,
        height: 60,
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkPrimary : AppColors.lightPrimary,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: isDark ? AppColors.darkPrimaryDark : AppColors.lightPrimaryDark,
              offset: const Offset(0, 4),
              blurRadius: 0,
              spreadRadius: 1,
            ),
          ],
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          style: TextStyle(
            fontFamily: "Look Boys",
            fontSize: 24,
            fontWeight: FontWeight.w400,
            color: isDark ? AppColors.darkOnPrimary : AppColors.lightOnPrimary,
          ),
        ),
      ),
    );
  }
}
