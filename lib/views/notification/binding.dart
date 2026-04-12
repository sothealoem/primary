import 'package:get/get.dart';
import 'package:baby_shake/views/views.dart';

class NotificationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NotificationController>(() => NotificationController());
  }
}
