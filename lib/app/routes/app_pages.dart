import 'package:get/get.dart';
import 'package:selintas/app/pages/splash/splash_page.dart';
import 'package:selintas/app/pages/welcome/welcome_binding.dart';
import 'package:selintas/app/pages/welcome/welcome_page.dart';
import '../pages/bottomnav/bottomnav_binding.dart';
import '../pages/bottomnav/bottomnav_page.dart';
import '../pages/folder/folder_page.dart';
import '../pages/record/record_binding.dart';
import '../pages/folder/folder_binding.dart';
import '../pages/record/record_page.dart';
import '../pages/splash/splash_binding.dart';


abstract class AppRoutes {
  static const BOTTOMNAV = '/bottomnav';
  static const RECORD = '/record';
  static const FOLDER = '/folder';
  static const SPLASH = '/splash' ;
  static const WELCOME = '/welcome' ;
}
class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.BOTTOMNAV,
      page: () => const BottomNavPage(),
      binding: BottomNavBinding(),
    ),
    GetPage(
      name: AppRoutes.RECORD,
      page: () => const RecordPage(),
      binding: RecordBinding(),
    ),
    GetPage(
      name: AppRoutes.FOLDER,
      page: () => const FolderPage(),
      binding: FolderBinding(),
    ),
    GetPage(
      name: AppRoutes.SPLASH,
      page: () => const SplashPage(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.WELCOME,
      page: () => const WelcomePage(),
      binding: WelcomeBinding(),
    ),
  ];
}