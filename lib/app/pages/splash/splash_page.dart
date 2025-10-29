import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../widgets/pill_button.dart';
import 'splash_controller.dart';

class SplashPage extends GetView<SplashController> {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 10),

              PillButton(
                text: 'Get Started',
                onPressed: () => controller.navigateToHome(),
                backgroundColor: const Color(0xFFA8A8A8),
                textColor: const Color(0xFF2D2D2D),
                borderColor: Colors.black,
              ),

              const Spacer(flex: 2),
            ],
          ),
        ),
      ),
    );
  }
}