import 'package:get/get.dart';
import 'package:baby_shake/views/views.dart';

class DashbordBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DashboardController>(() => DashboardController());
  }
}
