import 'package:get/get.dart';
import 'package:baby_shake/views/language/language.dart';

class LanguageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LanguageController>(() => LanguageController());
  }
}
