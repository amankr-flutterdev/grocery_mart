import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/app_routes.dart';

class VerificationController extends GetxController {
  var phoneNumber = ''.obs;

  var secondsRemaining = 45.obs;

  var isResendEnabled = false.obs;

  var isLoading = false.obs;

  Timer? timer;

  List<TextEditingController> otpControllers = List.generate(
    6,
        (index) => TextEditingController(),
  );

  List<FocusNode> focusNodes = List.generate(
    6,
        (index) => FocusNode(),
  );

  @override
  void onInit() {
    super.onInit();

    final data = Get.arguments;

    if (data != null && data["phone"] != null) {
      phoneNumber.value = data["phone"];
    }

    startTimer();

    showOtpSnackbar();
  }

  void startTimer() {
    secondsRemaining.value = 45;
    isResendEnabled.value = false;

    timer?.cancel();

    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (secondsRemaining.value > 0) {
        secondsRemaining.value--;
      } else {
        isResendEnabled.value = true;
        timer.cancel();
      }
    });
  }

  void showOtpSnackbar() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Get.snackbar(
        "OTP",
        "Demo OTP Verified",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    });
  }

  String get timerText {
    int minutes = secondsRemaining.value ~/ 60;
    int seconds = secondsRemaining.value % 60;

    return "${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}";
  }

  Future<void> verifyOtp() async {
    String otp = otpControllers.map((e) => e.text).join();

    if (otp.length != 6) {
      Get.snackbar(
        "Error",
        "Enter 6 digit OTP",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    isLoading.value = true;

    await Future.delayed(const Duration(seconds: 1));

    isLoading.value = false;

    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.check_circle,
                color: Colors.green,
                size: 70,
              ),
              SizedBox(height: 16),
              Text(
                "Verification Successful",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: false,
    );

    Future.delayed(const Duration(seconds: 2), () {
      Get.back();
      Get.offAllNamed(AppRoutes.nav);
    });
  }

  void resendOtp() {
    if (isResendEnabled.value) {
      startTimer();

      Get.snackbar(
        "OTP",
        "Demo OTP Sent Again",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    }
  }

  @override
  void onClose() {
    timer?.cancel();

    for (var controller in otpControllers) {
      controller.dispose();
    }

    for (var node in focusNodes) {
      node.dispose();
    }

    super.onClose();
  }
}