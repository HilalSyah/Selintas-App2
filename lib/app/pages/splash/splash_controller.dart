import 'package:get/get.dart';
import '../../routes/app_pages.dart';

class SplashController extends GetxController {
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    print('SplashController initialized');
  }

  @override
  void onClose() {
    print('SplashController disposed');
    super.onClose();
  }

  void navigateToHome() {
    Get.offAllNamed(AppRoutes.WELCOME);
  }

  // Optional: Auto navigate after delay
  Future<void> autoNavigate() async {
    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 2));
    navigateToHome();
  }
}