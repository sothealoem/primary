import 'package:baby_shake/views/request_leave/widgets/student_card1.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:baby_shake/core/constants/ui_constants.dart';
import 'package:baby_shake/core/extensions/int.dart';
import 'package:baby_shake/views/start/widgets/custom_indicator.dart';
import 'package:baby_shake/views/start/widgets/customize_app_bar.dart';
import 'package:baby_shake/views/views.dart';

class RequestLeaveView extends GetView<RequestLeaveController> {
  const RequestLeaveView({super.key});

  void onSearch() async {
    if (!controller.formKey.currentState!.validate()) {
      return;
    }
    await controller.fetchTracking();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CustomizeAppBar(
              title: 'ស្នើសុំច្បាប់',
              subTitle: 'លោកអ្នកអាចបំពេញ',
            ),
            UIConstants.spacingSmall.height,
            CustomIndicator(progress: 1 / 4),
            Expanded(child: Container(child: StudentCard1Widget())),
          ],
        ),
      ),
    );
  }
}
