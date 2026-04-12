import 'package:get/get.dart';
import 'package:baby_shake/views/views.dart';

class StudentInformationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StudentInformationController>(
      () => StudentInformationController(),
    );
  }
}
