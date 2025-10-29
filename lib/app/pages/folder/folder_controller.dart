import 'package:get/get.dart';

class FolderController extends GetxController {
  // State management untuk Folder Page
  var folders = <String>[].obs;

  @override
  void onInit() {
    super.onInit();
    print('FolderController initialized');
    loadFolders();
  }

  @override
  void onClose() {
    print('FolderController disposed');
    super.onClose();
  }

  void loadFolders() {
    // Contoh data dummy
    folders.value = ['Folder 1', 'Folder 2', 'Folder 3'];
  }

  void addFolder(String folderName) {
    folders.add(folderName);
  }

  void deleteFolder(int index) {
    folders.removeAt(index);
  }
}