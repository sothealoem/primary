import 'package:get/get.dart';
import 'package:baby_shake/views/views.dart';

class ScanBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ScanController>(() => ScanController());
  }
}
