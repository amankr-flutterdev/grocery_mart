import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../verification/verification_binding/verification_binding.dart';
import '../../verification/verification_screen/verification_screen.dart';

class SignupController extends GetxController {
  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  RxBool isPasswordHidden = true.obs;
  RxBool isConfirmPasswordHidden = true.obs;
  RxBool isTermsAccepted = false.obs;
  RxBool isLoading = false.obs;

  String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Please enter your full name";
    }
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Please enter your email";
    }

    if (!GetUtils.isEmail(value)) {
      return "Please enter valid email";
    }

    return null;
  }

  String? validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Please enter phone number";
    }

    if (value.length != 10) {
      return "Enter valid phone number";
    }

    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Please create password";
    }

    if (value.length < 6) {
      return "Password minimum 6 characters";
    }

    return null;
  }

  String? validateConfirmPassword(String? value) {
    if (value != passwordController.text) {
      return "Password not match";
    }
    return null;
  }

  Future<void> signupUser() async {
    if (!formKey.currentState!.validate()) return;

    if (!isTermsAccepted.value) {
      Get.snackbar(
        "Terms",
        "Please accept terms & conditions",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    isLoading.value = true;

    await Future.delayed(const Duration(seconds: 1));

    Get.snackbar(
      "Success",
      "Account Created Successfully",
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );

    Get.to(
          () => const VerificationScreen(),
      binding: VerificationBinding(),
      arguments: {
        "phone": phoneController.text.trim(),
      },
    );

    isLoading.value = false;
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}