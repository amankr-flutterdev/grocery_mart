import 'package:get/get.dart';
import '../order_success_controller/order_success_controller.dart';

class OrderSuccessBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OrderSuccessController>(
      () => OrderSuccessController(),
      fenix: true,
    );
  }
}
