import 'package:flutter/material.dart';
import 'package:si_math/theme/app_colors.dart';

class CustomBottomNavBar extends StatefulWidget {
  final Function(int) onTap;
  final int currentIndex;

  const CustomBottomNavBar({
    Key? key,
    required this.onTap,
    this.currentIndex = 0,
  }) : super(key: key);

  @override
  State<CustomBottomNavBar> createState() => _CustomBottomNavBarState();
}

class _CustomBottomNavBarState extends State<CustomBottomNavBar> {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      height: 76,
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.lightSurfaceVariant,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.3 : 0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 18),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(
              icon: Icons.home_outlined,
              index: 0,
              isSelected: widget.currentIndex == 0,
              isDark: isDark,
            ),
            _buildNavItem(
              icon: Icons.emoji_events_outlined,
              index: 1,
              isSelected: widget.currentIndex == 1,
              isDark: isDark,
            ),
            _buildNavItem(
              icon: Icons.camera_alt_outlined,
              index: 2,
              isSelected: widget.currentIndex == 2,
              isDark: isDark,
            ),
            _buildNavItem(
              icon: Icons.person_outline,
              index: 3,
              isSelected: widget.currentIndex == 3,
              isDark: isDark,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required int index,
    required bool isSelected,
    required bool isDark,
  }) {
    final selectedColor = isDark ? AppColors.darkPrimary : AppColors.lightPrimary;
    final unselectedColor = isDark ? AppColors.darkOnSurfaceInactive : AppColors.lightOnSurfaceInactive;
    final backgroundColor = isSelected ? selectedColor : Colors.transparent;
    final iconColor = isSelected ? (isDark ? AppColors.darkOnPrimary : AppColors.lightOnPrimary) : unselectedColor;
    
    return GestureDetector(
      onTap: () => widget.onTap(index),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 10.0),
        child: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: backgroundColor,
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: iconColor,
            size: 24,
          ),
        ),
      ),
    );
  }
}
