import 'package:get/get.dart';
import 'package:baby_shake/views/views.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SplashController>(() => SplashController());
  }
}
