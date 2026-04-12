import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:baby_shake/core/constants/ui_constants.dart';
import 'package:baby_shake/core/extensions/int.dart';
import 'package:baby_shake/views/start/widgets/custom_indicator.dart';
import 'package:baby_shake/views/start/widgets/customize_app_bar.dart';
import 'package:baby_shake/views/views.dart';

class StandingsView extends GetView<StandingsController> {
  const StandingsView({super.key});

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
              title: 'ពិនិត្យលទ្ធផលពិន្ទុ',
              subTitle: 'លោកអ្នកអាចពិនិត្យលទ្ធផលកូនៗ​ បាននៅខាងក្រោមនេះ',
            ),
          ),
          UIConstants.spacingSmall.height,
          CustomIndicator(progress: 1 / 4),
          UIConstants.spacingSmall.height,
          Expanded(
            child: SingleChildScrollView(
              child: Container(child: StandingsCardWidget()),
            ),
          ),
        ],
      ),
    );
  }
}
