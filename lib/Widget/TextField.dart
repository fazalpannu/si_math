import 'package:flutter/material.dart';
import 'package:si_math/theme/app_colors.dart';

class CustomTextField extends StatelessWidget {
  final String? hintText;
  final bool obscureText;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final FormFieldValidator<String>? validator;
  final TextInputType? keyboardType;
  final bool enabled;
  final int? maxLines;
  final EdgeInsetsGeometry? contentPadding;
  final double borderRadius;
  final Color? borderColor;
  final Color? fillColor;
  final Color? shadowColor;
  final bool hasShadow;
  final TextStyle? textStyle;
  final Widget? prefixIcon;
  final Widget? suffixIcon;

  const CustomTextField({
    Key? key,
    this.hintText,
    this.obscureText = false,
    this.controller,
    this.onChanged,
    this.validator,
    this.keyboardType,
    this.enabled = true,
    this.maxLines = 1,
    this.contentPadding,
    this.borderRadius = 12.0,
    this.borderColor,
    this.fillColor,
    this.shadowColor,
    this.hasShadow = true,
    this.textStyle,
    this.prefixIcon,
    this.suffixIcon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    final effectiveBorderColor =
        borderColor ?? (isDark ? AppColors.darkBorder : AppColors.lightBorder);
    final effectiveFillColor =
        fillColor ?? (isDark ? AppColors.darkSurfaceVariant : AppColors.lightSurfaceVariant);
    final effectiveShadowColor =
        shadowColor ?? (isDark ? AppColors.darkShadow : AppColors.lightShadow);
    
    Widget textField = TextField(
      controller: controller,
      obscureText: obscureText,
      onChanged: onChanged,
      keyboardType: keyboardType,
      enabled: enabled,
      maxLines: maxLines,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(
          color: isDark ? AppColors.darkOnSurfaceInactive : AppColors.lightOnSurfaceInactive,
        ),
        contentPadding: contentPadding ??
            const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(
            color: effectiveBorderColor,
            width: 2,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(
            color: effectiveBorderColor,
            width: 2,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(
            color: Theme.of(context).primaryColor,
            width: 2,
          ),
        ),
        filled: true,
        fillColor: effectiveFillColor,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
      ),
      style: textStyle ??
          TextStyle(
            color: isDark ? AppColors.darkOnSurface : AppColors.lightOnSurface,
            shadows: [
              Shadow(
                color: isDark ? AppColors.darkShadow : AppColors.lightShadow,
                offset: const Offset(0, 2),
                blurRadius: 0,
              ),
            ],
          ),
    );

    if (hasShadow) {
      return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(borderRadius),
          boxShadow: [
            BoxShadow(
              color: effectiveShadowColor,
              offset: const Offset(0, 2),
              blurRadius: 0,
              spreadRadius: 0,
            ),
          ],
        ),
        child: textField,
      );
    }

    return textField;
  }
}
