import 'package:get/get.dart';
import 'package:baby_shake/views/views.dart';

class StandingsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StandingsController>(() => StandingsController());
  }
}
