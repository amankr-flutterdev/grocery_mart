import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/app_routes.dart';

class LoginController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool obscurePassword = true.obs;
  RxBool isEmailOption = true.obs;

  RxString usernameText = ''.obs;
  RxString passwordText = ''.obs;

  RxBool isFormValid = false.obs;

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void togglePassword() {
    obscurePassword.value = !obscurePassword.value;
  }

  void selectOption(bool isEmail) {
    if (isEmailOption.value != isEmail) {
      isEmailOption.value = isEmail;
      emailController.clear();
      usernameText.value = '';
      checkFormValid();
    }
  }

  void checkFormValid() {
    isFormValid.value =
        emailController.text.trim().isNotEmpty &&
            passwordController.text.trim().length >= 6;
  }

  @override
  void onInit() {
    super.onInit();

    emailController.addListener(() {
      usernameText.value = emailController.text;
      checkFormValid();
    });

    passwordController.addListener(() {
      passwordText.value = passwordController.text;
      checkFormValid();
    });
  }

  Future<void> loginUser() async {
    if (!isFormValid.value) {
      Get.snackbar(
        "Error",
        "Enter valid email and password",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    isLoading.value = true;

    await Future.delayed(const Duration(seconds: 1));

    Get.snackbar(
      "Success",
      "Login Successful",
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );

    Get.offAllNamed(AppRoutes.nav);

    isLoading.value = false;
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}