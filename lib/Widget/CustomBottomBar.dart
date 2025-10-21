import 'package:flutter/material.dart';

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
    return Container(
      height: 76,
      decoration: BoxDecoration(
        color: const Color(0xFFFDF4F3), // Light pinkish background
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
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
            ),
            _buildNavItem(
              icon: Icons.emoji_events_outlined,
              index: 1,
              isSelected: widget.currentIndex == 1,
            ),
            _buildNavItem(
              icon: Icons.camera_alt_outlined,
              index: 2,
              isSelected: widget.currentIndex == 2,
            ),
            _buildNavItem(
              icon: Icons.person_outline,
              index: 3,
              isSelected: widget.currentIndex == 3,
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
  }) {
    return GestureDetector(
      onTap: () => widget.onTap(index),
      child: isSelected
          ? Padding(
              padding: const EdgeInsets.only(bottom: 10.0),
              child: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color(
                          0xFFCF4233) // Reddish-orange color for selected
                      : Colors.transparent,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: isSelected
                      ? Colors.white
                      : const Color(
                          0xFFCF4233), // Same color but for unselected state
                  size: 24,
                ),
              ),
            )
          : Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(
                        0xFFCF4233) // Reddish-orange color for selected
                    : Colors.transparent,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: isSelected
                    ? Colors.white
                    : const Color(
                        0xFFCF4233), // Same color but for unselected state
                size: 24,
              ),
            ),
    );
  }
}
