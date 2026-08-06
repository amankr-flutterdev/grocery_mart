import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import '../order_success_controller/order_success_controller.dart';

class OrderSuccessScreen extends GetWidget<OrderSuccessController> {
  const OrderSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4FFF5),
      body: SafeArea(
        child: Obx(
          () => AnimatedSwitcher(
            duration: const Duration(milliseconds: 500),
            child: controller.isLoading.value
                ? const Center(
                    child: CircularProgressIndicator(color: Colors.green),
                  )
                : SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        const SizedBox(height: 20),

                        Lottie.network(
                          'https://assets2.lottiefiles.com/packages/lf20_jbrw3hcz.json',
                          height: 230,
                          repeat: true,
                          animate: true,
                        ),
                        const SizedBox(height: 15),

                        const Text(
                          "Order Placed Successfully",
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        const Text(
                          "Thank you for shopping with Grocery Shop",
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.grey, fontSize: 16),
                        ),

                        const SizedBox(height: 30),

                        Container(
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(color: Colors.black12, blurRadius: 12),
                            ],
                          ),
                          child: Column(
                            children: [
                              infoRow("Order ID", controller.orderId),

                              const Divider(),

                              infoRow("Order Date", controller.orderDate),

                              const Divider(),

                              infoRow(
                                "Payment",
                                controller.paymentMethod.value,
                              ),

                              const Divider(),

                              Obx(
                                () => infoRow(
                                  "Subtotal",
                                  controller.subTotal.value,
                                ),
                              ),

                              const Divider(),

                              Obx(
                                () => infoRow(
                                  "Delivery",
                                  controller.deliveryFee.value,
                                ),
                              ),

                              const Divider(),

                              Obx(
                                () => infoRow(
                                  "Total Paid",
                                  controller.totalAmount.value,
                                  isGreen: true,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 35),

                        SizedBox(
                          width: double.infinity,
                          height: 55,
                          child: ElevatedButton.icon(
                            onPressed: controller.trackOrder,
                            icon: const Icon(
                              Icons.local_shipping,
                              color: Colors.white,
                            ),
                            label: const Text(
                              "Track Order",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              elevation: 5,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 15),

                        SizedBox(
                          width: double.infinity,
                          height: 55,
                          child: OutlinedButton(
                            onPressed: controller.continueShopping,
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: Colors.green),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            child: const Text(
                              "Continue Shopping",
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.green,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
        ),
      ),
    );
  }

  Widget infoRow(String title, String value, {bool isGreen = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Text(title, style: const TextStyle(color: Colors.grey, fontSize: 15)),

          const Spacer(),

          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: isGreen ? Colors.green : Colors.black,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}
