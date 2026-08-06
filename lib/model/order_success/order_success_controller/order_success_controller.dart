import 'package:get/get.dart';
import '../../cart/cart_controller/cart_controller.dart';

class OrderSuccessController extends GetxController {
  final CartController cartController = Get.find<CartController>();

  final isLoading = true.obs;

  final totalAmount = "".obs;
  final subTotal = "".obs;
  final deliveryFee = "".obs;
  final paymentId = "".obs;

  late final String orderId;
  late final String orderDate;

  final paymentMethod = "Online Payment".obs;

  @override
  void onInit() {
    super.onInit();

    final now = DateTime.now();

    orderId =
    "#GS${now.millisecondsSinceEpoch.toString().substring(6)}";

    orderDate =
    "${now.day}/${now.month}/${now.year} ${now.hour}:${now.minute.toString().padLeft(2, '0')}";

    final data = Get.arguments ?? {};

    totalAmount.value =
    "₹${((data["total"] ?? 0.0) as num).toStringAsFixed(2)}";

    subTotal.value =
    "₹${((data["subtotal"] ?? 0.0) as num).toStringAsFixed(2)}";

    deliveryFee.value =
    "₹${((data["delivery"] ?? 0.0) as num).toStringAsFixed(2)}";

    paymentId.value = data["paymentId"] ?? "";

    Future.delayed(const Duration(milliseconds: 1200), () {
      isLoading.value = false;
    });
  }

  Future<void> continueShopping() async {
    isLoading.value = true;

    await Future.delayed(const Duration(seconds: 2));

    cartController.clearCart();

    Get.offAllNamed("/home");
  }

  void trackOrder() {
    Get.toNamed(
      "/track-order",
      arguments: {
        "orderId": orderId,
        "paymentId": paymentId.value,
        "total": double.tryParse(
          totalAmount.value.replaceAll("₹", ""),
        ) ??
            0.0,
        "subtotal": double.tryParse(
          subTotal.value.replaceAll("₹", ""),
        ) ??
            0.0,
        "delivery": double.tryParse(
          deliveryFee.value.replaceAll("₹", ""),
        ) ??
            0.0,
      },
    );
  }}