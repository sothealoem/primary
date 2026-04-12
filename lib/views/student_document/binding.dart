import 'package:get/get.dart';
import 'package:baby_shake/views/student_document/controller.dart';

class StudentDocumentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StudentDocumentController>(() => StudentDocumentController());
  }
}
