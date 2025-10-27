import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:si_math/theme/app_colors.dart';

class CustomTextField2 extends StatelessWidget {
  final String label;
  final String hint;

  const CustomTextField2({
    super.key,
    required this.label,
    required this.hint,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Label text
        Text(
          label,
          style: GoogleFonts.montserratAlternates(
            fontWeight: FontWeight.w400,
            fontSize: 16,
            height: 1.0,
            letterSpacing: 0.09,
            color: isDark ? AppColors.darkOnSurface : AppColors.lightOnSurface,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: GoogleFonts.montserratAlternates(
              fontWeight: FontWeight.w700,
              fontSize: 20,
              height: 1.27,
              letterSpacing: 0.09,
              color: isDark ? AppColors.darkOnSurface : AppColors.lightOnSurface,
            ),
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(vertical: 4),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(
                color: isDark ? AppColors.darkPrimary : AppColors.lightPrimary,
                width: 1,
              ),
            ),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(
                color: isDark ? AppColors.darkPrimary : AppColors.lightPrimary,
                width: 1.2,
              ),
            ),
          ),
          style: GoogleFonts.montserratAlternates(
            fontWeight: FontWeight.w700,
            fontSize: 20,
            height: 1.27,
            letterSpacing: 0.09,
            color: isDark ? AppColors.darkOnSurface : AppColors.lightOnSurface,
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
