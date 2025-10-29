import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:selintas/app/value/appcolors.dart';
import 'folder_controller.dart';


class FolderPage extends GetView<FolderController> {
  const FolderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.FFFFFF,
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'FOLDER Page',
            style: TextStyle(color: AppColors.F00000, fontSize: 28),
          ),
        ],
      ),
    );
  }
}