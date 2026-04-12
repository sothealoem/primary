import 'package:get/get.dart';
import 'package:baby_shake/views/views.dart';

class PaymentCollectionBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PaymentCollectionController>(
      () => PaymentCollectionController(),
    );
  }
}
