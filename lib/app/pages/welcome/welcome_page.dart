import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:selintas/app/pages/welcome/welcome_controller.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../value/appcolors.dart';
import '../../widgets/pill_button.dart';

class WelcomePage extends GetView<WelcomeController> {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      body: Stack(
        children: [
          // --- PAGE VIEW ---
          PageView(
            controller: controller.pageController,
            onPageChanged: controller.onPageChanged,
            children: const [
              _OnboardingSlide(
                image: 'assets/images/slide1.png',
                title: 'Tangkap Setiap Kata \nTanpa Terlewat',
                subtitle:
                'Rekam rapatmu dengan sekali sentuh.\nSelintas siap mendengarkan\ndan menangkap setiap detail penting\ndengan cermat.',
              ),
              _OnboardingSlide(
                image: 'assets/images/slide1.png',
                title: 'Ubah percakapan\njadi tulisan otomatis.',
                subtitle:
                'Tak perlu menulis manual.\nSelintas otomatis mentranskrip\nsetiap percakapan\njadi teks yang rapi dan mudah dibaca.',
              ),
              _OnboardingSlide(
                image: 'assets/images/slide1.png',
                title: 'Dapatkan ringkasan instan\ndan padat.',
                subtitle:
                'Hasil rapat langsung tersusun\njadi poin-poin penting.\nHemat waktu,\nfokus ke hal yang benar-benar penting.',
              ),
            ],
          ),

          // --- INDIKATOR HALAMAN ---
          Positioned(
            bottom: 150,
            left: 0,
            right: 0,
            child: Center(
              child: SmoothPageIndicator(
                controller: controller.pageController,
                count: 3,
                effect: const WormEffect(
                  dotColor: Colors.grey,
                  activeDotColor: Colors.black,
                  dotHeight: 8,
                  dotWidth: 8,
                ),
              ),
            ),
          ),

          // --- TOMBOL BAWAH ---
          Positioned(
            bottom: 40,
            left: 20,
            right: 20,
            child: Obx(() {
              int current = controller.currentPage.value;

              // jika di halaman terakhir
              if (current == 2) {
                return AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  child: PillButton(
                    key: const ValueKey('start'),
                    text: 'Mulai Sekarang',
                    onPressed: controller.goToHome,
                    backgroundColor: AppColors.B8B8B8,
                    textColor: AppColors.F00000,
                    borderColor: AppColors.F00000,
                  ),
                );
              }

              // jika di halaman pertama
              if (current == 0) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                      onPressed: controller.skipToLast,
                      child: const Text(
                        'Skip',
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    PillButton(
                      text: 'Next',
                      icon: Icons.arrow_forward_rounded,
                      onPressed: controller.nextPage,
                      backgroundColor: AppColors.B8B8B8,
                      textColor: AppColors.F00000,
                      borderColor: AppColors.F00000,
                    ),
                  ],
                );
              }

              // jika di halaman ke-2 (index 1)
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // tombol kembali
                  GestureDetector(
                    onTap: controller.prevPage,
                    child: const Icon(
                      Icons.arrow_back_rounded,
                      color: AppColors.F00000,
                      size: 32, // bisa disesuaikan
                    ),
                  ),


                  // tombol lanjut
                  PillButton(
                    text: 'Next',
                    icon: Icons.arrow_forward_rounded,
                    onPressed: controller.nextPage,
                    backgroundColor: AppColors.B8B8B8,
                    textColor: AppColors.F00000,
                    borderColor: AppColors.F00000,
                  ),
                ],
              );
            }),
          ),
        ],
      ),
    );
  }
}

// --- SLIDE KONTEN ---
class _OnboardingSlide extends StatelessWidget {
  final String image;
  final String title;
  final String subtitle;

  const _OnboardingSlide({
    required this.image,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 32,
        right: 32,
        top: 0, // ⬆️ naikkan konten sedikit dari tengah
        bottom: 100, // biar ga ganggu indikator
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 20),
          Image.asset(image, height: 360), // sedikit lebih kecil biar pas
          const SizedBox(height: 40),
          Text(
            title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black,
              height: 1.3,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.black45,
              height: 1.4,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}