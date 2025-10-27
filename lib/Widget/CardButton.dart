import 'package:flutter/material.dart';
import 'package:si_math/Profile/RoleBase.dart';
import 'package:si_math/theme/app_colors.dart';

class CustomCardButton extends StatelessWidget {
  final String img;
  final String text;
  final VoidCallback? onTap;

  const CustomCardButton({
    Key? key,
    required this.img,
    required this.text,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return GestureDetector(
      onTap: onTap ??
          () {
            print("$text button tapped!");
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => RoleBase()),
            );
          },
      child: Container(
        width: 210,
        height: 140,
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCardBackground : AppColors.lightCardBackground,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: isDark ? AppColors.darkShadow : AppColors.lightShadow,
              offset: const Offset(0, 2),
              blurRadius: 0,
              spreadRadius: 1,
            ),
          ],
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(img),
              const SizedBox(height: 16),
              Text(
                text,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: "Look Boys",
                  fontWeight: FontWeight.w400,
                  fontSize: 20,
                  height: 1.0,
                  letterSpacing: 1.2,
                  color: isDark ? AppColors.darkOnSurface : AppColors.lightOnSurface,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
