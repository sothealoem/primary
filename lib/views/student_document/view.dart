import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:baby_shake/core/constants/ui_constants.dart';
import 'package:baby_shake/core/extensions/int.dart';
import 'package:baby_shake/views/start/widgets/custom_indicator.dart';
import 'package:baby_shake/views/start/widgets/customize_app_bar.dart';
import 'package:baby_shake/views/student_document/controller.dart';
import 'package:baby_shake/views/student_document/widget/student_document.dart';

class StudentDocumentView extends GetView<StudentDocumentController> {
  const StudentDocumentView({super.key});

  void onSearch() async {
    if (!controller.formKey.currentState!.validate()) {
      return;
    }
    await controller.fetchTracking();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SafeArea(
            bottom: false,
            child: CustomizeAppBar(
              title: 'ព័ត៌មានប្រវត្ដិរូបសិស្ស',
              subTitle: 'លោកអ្នកអាចតាមដានពី ស្ថានភាពកូនៗ បាននៅខាងក្រោម៖',
            ),
          ),
          UIConstants.spacingSmall.height,
          CustomIndicator(progress: 1 / 4),
          StudentDocumentWidget(),
        ],
      ),
    );
  }
}
