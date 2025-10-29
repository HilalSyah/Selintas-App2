import 'package:flutter/material.dart';

import '../value/appcolors.dart';

class PillBottomNavigation extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  final Color backgroundColor;
  final Color selectedColor;
  final Color unselectedColor;
  final Color pillColor;

  const PillBottomNavigation({
    Key? key,
    required this.currentIndex,
    required this.onTap,
    this.backgroundColor = AppColors.B8B8B8,
    this.selectedColor = AppColors.F202020,
    this.unselectedColor = AppColors.D9D9D9,
    this.pillColor = AppColors.B8B8B8,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: pillColor,
          borderRadius: BorderRadius.circular(50),
          border: Border.all(
            color: AppColors.F00000,
            width: 3,
          ),

          // 🔹 efek 3D cuma untuk container utama
          boxShadow: const [
            // sisi bawah gelap
            BoxShadow(
              color: AppColors.F00000,
              offset: Offset(1, 5),
              blurRadius: 0,
              spreadRadius: 0,
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildNavItem(
              icon: Icons.mic,
              index: 0,
              isSelected: currentIndex == 0,
            ),
            const SizedBox(width: 20),
            _buildNavItem(
              icon: Icons.folder_outlined,
              index: 1,
              isSelected: currentIndex == 1,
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
      onTap: () => onTap(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        width: 70,
        height: 70,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isSelected ? selectedColor : unselectedColor,
        ),
        child: Icon(
          icon,
          size: 30,
          color: isSelected ? AppColors.FFFFFF : backgroundColor,
        ),
      ),
    );
  }
}
