import 'package:get/get.dart';
import 'package:baby_shake/views/views.dart';

class OnlineCoursesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OnlineCoursesController>(() => OnlineCoursesController());
  }
}
