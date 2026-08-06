import 'package:get/get.dart';

  class PaymentController extends GetxController {
  var selectedPaymentMethod = 0.obs;

  var subtotal = 120.00.obs;
  var shippingFee = 5.00.obs;
  var discount = 10.00.obs;

  double get totalAmount => (subtotal.value + shippingFee.value) - discount.value;

  void processPayment() {
  print("Processing payment for method: ${selectedPaymentMethod.value}");
  print("Total Amount to pay: \$${totalAmount}");
  }

}
