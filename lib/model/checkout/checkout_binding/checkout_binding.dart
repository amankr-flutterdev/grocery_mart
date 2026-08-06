import 'package:get/get.dart';
import '../../address/address_controller/address_controller.dart';
import '../checkout_controller/checkout_controller.dart';

class CheckoutBinding extends Bindings {

  @override
  void dependencies() {
    Get.lazyPut<CheckoutController>(() => CheckoutController());
    Get.lazyPut<AddressController>(() => AddressController());
  }
}
