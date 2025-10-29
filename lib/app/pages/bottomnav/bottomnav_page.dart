import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'bottomnav_controller.dart';

class BottomNavPage extends GetView<BottomNavController> {
  const BottomNavPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2D2D2D),
      body: Stack(
        children: [
          // 🔹 tampilin page aktif
          Obx(() => controller.pages[controller.currentIndex.value]),

          // 🔹 bottom nav mengambang di atas
          Positioned(
            left: 0,
            right: 0,
            bottom: 30,
            child: Center(
              child: Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  color: const Color(0xFFA8A8A8),
                  borderRadius: BorderRadius.circular(50),
                  border: Border.all(color: Colors.black, width: 3),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black,
                      offset: Offset(2, 5),
                      blurRadius: 0,
                      spreadRadius: 0,
                    ),
                  ],
                ),
                child: Obx(() {
                  final index = controller.currentIndex.value;
                  return Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildNavItem(
                        icon: Icons.mic,
                        isSelected: index == 0,
                        onTap: () => controller.changePage(0),
                      ),
                      const SizedBox(width: 20),
                      _buildNavItem(
                        icon: Icons.folder_outlined,
                        isSelected: index == 1,
                        onTap: () => controller.changePage(1),
                      ),
                    ],
                  );
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        width: 70,
        height: 70,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isSelected
              ? const Color(0xFF2D2D2D)
              : const Color(0xFFE8E8E8),
        ),
        child: Icon(
          icon,
          size: 30,
          color: isSelected ? Colors.white : const Color(0xFF2D2D2D),
        ),
      ),
    );
  }
}