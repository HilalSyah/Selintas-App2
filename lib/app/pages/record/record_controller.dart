import 'package:get/get.dart';

class RecordController extends GetxController {
  // State management untuk Record Page
  var isRecording = false.obs;

  @override
  void onInit() {
    super.onInit();
    print('RecordController initialized');
  }

  @override
  void onClose() {
    print('RecordController disposed');
    super.onClose();
  }

  void toggleRecording() {
    isRecording.value = !isRecording.value;
  }
}