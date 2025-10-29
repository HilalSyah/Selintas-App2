import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../../routes/app_pages.dart';

class WelcomeController extends GetxController {
  final pageController = PageController();
  var currentPage = 0.obs;

  void onPageChanged(int index) {
    currentPage.value = index;
  }

  void nextPage() {
    if (currentPage.value < 2) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  void prevPage() {
    if (currentPage.value > 0) {
      pageController.previousPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  void skipToLast() {
    pageController.jumpToPage(2);
  }

  void goToHome() {
    Get.offAllNamed(AppRoutes.BOTTOMNAV);
  }
}
