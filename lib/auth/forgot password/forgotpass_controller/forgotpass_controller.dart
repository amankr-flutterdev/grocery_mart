import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../verification/verification_binding/verification_binding.dart';
import '../../verification/verification_screen/verification_screen.dart';

class ForgotPassController extends GetxController {
  final GlobalKey<FormState> forgotFormKey = GlobalKey<FormState>();
  final TextEditingController phoneController = TextEditingController();
  final RxBool isLoading = false.obs;

  Future<void> sendOtp() async {
    if (!forgotFormKey.currentState!.validate()) return;

    isLoading.value = true;

    try {
      String fullPhoneNumber = "+91${phoneController.text.trim()}";
      print("Sending OTP to: $fullPhoneNumber");

      await Future.delayed(const Duration(seconds: 2));

      isLoading.value = false;

      Get.snackbar(
        "Success",
        "OTP sent successfully.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );

      Get.to(
            () => VerificationScreen(),
        binding: VerificationBinding(),
        arguments: fullPhoneNumber,
      );
    } catch (e) {
      isLoading.value = false;

      Get.snackbar(
        "Error",
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  String? phoneValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Please enter your mobile number";
    }
    if (value.trim().length != 10) {
      return "Mobile number must be exactly 10 digits";
    }
    return null;
  }

  @override
  void onClose() {
    phoneController.dispose();
    super.onClose();
  }
}
