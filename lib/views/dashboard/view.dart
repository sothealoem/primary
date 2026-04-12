import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:baby_shake/core/core.dart';
import 'package:baby_shake/models/models.dart';
import 'package:baby_shake/views/views.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const DrawerWidget(),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator(color: AppColor.red));
        }

        final DashboardModel? dashboard = controller.dashboardModel.value;
        // if (dashboard == null) {
        //   return DashboardWidget();
        // }

        // if (!UserRepository.shared.isDriver) {
        //   return CustomerDashboardView(dashboard: dashboard);
        // }

        return DashboardWidget();
      }),
    );
  }
}
