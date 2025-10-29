import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:selintas/app/pages/record/record_controller.dart';
import 'package:selintas/app/value/appcolors.dart';

class RecordPage extends GetView<RecordController> {
  const RecordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.FFFFFF,
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Record Page',
            style: TextStyle(color: AppColors.F00000, fontSize: 28),
          ),
        ],
      ),
    );
  }
}