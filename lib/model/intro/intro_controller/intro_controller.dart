import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../auth/forgot password/forgotpass_controller/forgotpass_controller.dart';
import '../../../auth/forgot password/forgotpass_screen/forgotpass_screen.dart';

class IntroController extends GetxController with GetSingleTickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<double> logoScaleAnimation;
  late Animation<Offset> buttonSlideAnimation;

  @override
  void onInit() {
    super.onInit();
    animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 1500),
    );
    logoScaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: animationController, curve: Curves.bounceOut),
    );
    buttonSlideAnimation = Tween<Offset>(begin: Offset(0, 1), end: Offset(0, 0)).animate(
      CurvedAnimation(parent: animationController, curve: Curves.easeOutCubic),
    );
    animationController.forward();
  }

  void navigateToSignIn() {
    Get.toNamed('/signin');
  }

  void navigateToLogin() {
    Get.toNamed('/login');
  }


  @override
  void onClose() {
    animationController.dispose();
    super.onClose();
  }
}
