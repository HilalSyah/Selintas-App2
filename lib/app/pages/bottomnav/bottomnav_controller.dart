import 'package:get/get.dart';
import '../folder/folder_binding.dart';
import '../folder/folder_page.dart';
import '../record/record_binding.dart';
import '../record/record_page.dart';

class BottomNavController extends GetxController {
  var currentIndex = 0.obs;

  final pages = [
    const RecordPage(),
    const FolderPage(),
  ];

  @override
  void onInit() {
    super.onInit();
    print('BottomNavController initialized');

    // Manual binding untuk setiap page
    RecordBinding().dependencies();
    FolderBinding().dependencies();
  }

  @override
  void onClose() {
    print('BottomNavController disposed');
    super.onClose();
  }

  void changePage(int index) {
    currentIndex.value = index;
  }
}