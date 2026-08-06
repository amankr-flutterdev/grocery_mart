import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import '../../address/address_controller/address_controller.dart';
import '../../address/address_screen/address_screen.dart';
import '../../cart/cart_controller/cart_controller.dart';
import '../../home/home_controller/home_controller.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

import '../../order_success/order_success_binding/order_success_binding.dart';
import '../../order_success/order_success_screen/order_success_screen.dart';

class CheckoutController extends GetxController {
  final cartController = Get.find<CartController>();
  final homeController = Get.find<HomeController>();

  late Razorpay razorpay;

  final isPlacingOrder = false.obs;

  final selectedPaymentMethod = 'UPI'.obs;
  final addressType = 'Home'.obs;
  final recipientName = 'Aman Kumar'.obs;

  final selectedAddress =
      '27, Chandanpura, Indira Nagar\nLakhnow, Uttar Pradesh - 221606, India'.obs;
  final recipientPhone = '+91 9153872804'.obs;

  final totalMRP = 0.0.obs;
  final discount = 0.0.obs;
  final deliveryCharges = 0.0.obs;
  final toPayAmount = 0.0.obs;
  final isLocating = false.obs;

  @override
  void onInit() {
    super.onInit();

    updateAmounts();

    razorpay = Razorpay();

    razorpay.on(
      Razorpay.EVENT_PAYMENT_SUCCESS,
      handlePaymentSuccess,
    );

    razorpay.on(
      Razorpay.EVENT_PAYMENT_ERROR,
      handlePaymentError,
    );

    razorpay.on(
      Razorpay.EVENT_EXTERNAL_WALLET,
      handleExternalWallet,
    );
  }
  Future<void> processPlaceOrder() async {
    isPlacingOrder.value = true;

    updateAmounts();

    await Future.delayed(const Duration(milliseconds: 500));

    isPlacingOrder.value = false;

    if (selectedPaymentMethod.value == "Cash on Delivery") {
      Get.to(() => const AddressScreen());
      return;
    }

    openRazorpay();
  }
  void updateAmounts() {
    totalMRP.value = cartController.grandTotal;
    toPayAmount.value = totalMRP.value;
  }
  void changePaymentMethod(String method) {
    selectedPaymentMethod.value = method;
  }

  void openRazorpay() {
    updateAmounts();

    var options = {
      'key': 'rzp_test_THgtWxAI7MlDtE',

      'amount': (toPayAmount.value * 100).round(),

      'currency': 'INR',

      'name': 'Grocery Shop',

      'description': 'Order Payment',

      'prefill': {
        'contact': recipientPhone.value.replaceAll('+91 ', ''),
        'email': 'aman23102005@gmail.com',
      },

      'theme': {
        'color': '#16A34A',
      },
    };

    try {
      razorpay.open(options);
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }
  void handlePaymentSuccess(PaymentSuccessResponse response) {
    Get.snackbar(
      "Payment Successful",
      "Payment ID: ${response.paymentId}",
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );

    updateAmounts();

    Get.to(
          () => const OrderSuccessScreen(),
      binding: OrderSuccessBinding(),
      arguments: {
        "total": cartController.grandTotal,
        "subtotal": cartController.subtotal,
        "delivery": cartController.deliveryFee,
        "paymentId": response.paymentId,
      },
    );

    // cartController.clearCart();
  }  void handlePaymentError(PaymentFailureResponse response) {
    Get.snackbar(
      "Failed",
      response.message ?? "Payment Failed",
      backgroundColor: Colors.red,
      colorText: Colors.white,
    );
  }

  void handleExternalWallet(ExternalWalletResponse response) {
    Get.snackbar(
      "Wallet",
      response.walletName ?? "aman",
    );
  }

  @override
  void onClose() {
    razorpay.clear();
    super.onClose();
  }

  // Future<void> getUserLiveLocation() async {
  //   try {
  //     print("Button Clicked");
  //     isLocating.value = true;
  //     LocationPermission permission = await Geolocator.checkPermission();
  //     if (permission == LocationPermission.denied) {
  //       permission = await Geolocator.requestPermission();
  //       if (permission == LocationPermission.denied) {
  //         isLocating.value = false;
  //         Get.snack bar(
  //           'Permission Denied',
  //           'Location permission is required to fetch live location.',
  //           snackPosition: SnackPosition.TOP,
  //           backgroundColor: Colors.green
  //         );
  //         return;
  //       }
  //     }
  //     if (permission == LocationPermission.deniedForever) {
  //       isLocating.value = false;
  //       Get.snack bar(
  //         'Permission Blocked',
  //         'Please enable location permissions from settings.',
  //         snackPosition: SnackPosition.TOP,
  //         backgroundColor: Colors.red
  //       );
  //       return;
  //     }
  //
  //     Position position = await Geolocator.getCurrentPosition(
  //       desiredAccuracy: LocationAccuracy.high,
  //     );
  //
  //     print("Latitude: ${position.latitude}");
  //     print("Longitude: ${position.longitude}");
  //     List<Placemark> placemarks = await placemarkFromCoordinates(
  //       position.latitude,
  //       position.longitude,
  //     );
  //     print("Placemarks: $placemarks");
  //
  //     if (placemarks.isNotEmpty) {
  //       Placemark place = placemarks.first;
  //       addressType.value = 'Current Location';
  //       String street = place.street ?? '';
  //       String subLocality = place.subLocality ?? '';
  //       String locality = place.locality ?? '';
  //       String administrativeArea = place.administrativeArea ?? '';
  //       String postalCode = place.postalCode ?? '';
  //
  //       selectedAddress.value =
  //           '$street, $subLocality, $locality, $administrativeArea - $postalCode';
  //       Get.back();
  //     }
  //   } catch (e) {
  //     Get.snackbar(
  //       'Error',
  //       'Could not fetch live location. Please try again.',
  //       snackPosition: SnackPosition.TOP,
  //       backgroundColor: Colors.red
  //     );
  //   } finally {
  //     isLocating.value = false;
  //   }
  // }

  Future<void> getUserLiveLocation() async {
    try {
      isLocating.value = true;

      print("Button Clicked");

      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      print("Service Enabled: $serviceEnabled");

      if (!serviceEnabled) {
        print("GPS OFF");
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      print("Permission Before: $permission");

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        print("Permission After: $permission");
      }

      if (permission == LocationPermission.deniedForever) {
        print("Permission Denied Forever");
        return;
      }

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      print("Latitude: ${position.latitude}");
      print("Longitude: ${position.longitude}");

      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      print("Placemarks: $placemarks");

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks.first;

        selectedAddress.value =
        "${place.street}, ${place.locality}, ${place.administrativeArea}, ${place.postalCode}";
      }
    } catch (e) {
      print("ERROR: $e");
    } finally {
      isLocating.value = false;
    }
  }

  void openAddressSelection() {
    final List<Map<String, String>> dummyAddresses = [
      {
        'type': 'Home',
        'name': 'Aman Kumar',
        'address': 'H.NO 12, Sasaram, Rohtas, Bihar, India - 821115',
        'phone': '+91 9153872804',
      },
      {
        'type': 'Office',
        'name': 'Aman Kumar',
        'address': 'H.NO 27, Basant Colony\nLakhnow, Uttar Pradesh - 221608, India',
        'phone': '+91 9153872804',
      },
      {
        'type': 'Friend House',
        'name': 'Sachin Kumar',
        'address': 'H.No 45, Sector 4, Vikas Nagar, Lucknow - 226022',
        'phone': '+91 7488537412',
      },
      {
        'type': '_',
        'name': '_',
        'address': '_',
        'phone': '_',
      },
    ];

    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Select Delivery Address',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E293B),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.black, size: 20),
                  onPressed: () => Get.back(),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Obx(
              () => InkWell(
                onTap: isLocating.value ? null : () => getUserLiveLocation(),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 16,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1FDF4),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: const Color(0xFF008000),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      isLocating.value
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Color(0xFF008000),
                              ),
                            )
                          : const Icon(
                              Icons.my_location,
                              color: Color(0xFF008000),
                              size: 18,
                            ),
                      const SizedBox(width: 10),
                      Text(
                        isLocating.value
                            ? 'Fetching Location...'
                            : 'Use Current Live Location',
                        style: const TextStyle(
                          color: Color(0xFF008000),
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Flexible(
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: dummyAddresses.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  var addr = dummyAddresses[index];
                  return Obx(() {
                    bool isCurrent = selectedAddress.value == addr['address'];
                    return InkWell(
                      onTap: () {
                        addressType.value = addr['type']!;
                        recipientName.value = addr['name']!;
                        selectedAddress.value = addr['address']!;
                        recipientPhone.value = addr['phone']!;
                        Get.back();
                      },
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: isCurrent
                              ? const Color(0xFFF1FDF4)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isCurrent
                                ? const Color(0xFF008000)
                                : const Color(0xFFE2E8F0),
                            width: isCurrent ? 1.5 : 1,
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              isCurrent
                                  ? Icons.radio_button_checked
                                  : Icons.radio_button_off,
                              color: isCurrent
                                  ? const Color(0xFF008000)
                                  : const Color(0xFF94A3B8),
                              size: 20,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    addr['type']!,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    addr['name']!,
                                    style: const TextStyle(
                                      color: Color(0xFF64748B),
                                      fontSize: 13,
                                    ),
                                  ),
                                  Text(
                                    addr['address']!,
                                    style: const TextStyle(
                                      color: Color(0xFF64748B),
                                      fontSize: 13,
                                      height: 1.3,
                                    ),
                                  ),
                                  Text(
                                    addr['phone']!,
                                    style: const TextStyle(
                                      color: Color(0xFF64748B),
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  });
                },
              ),
            ),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }
}
