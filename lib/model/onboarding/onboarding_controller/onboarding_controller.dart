import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnboardingController extends GetxController {

  final List<Map<String, String>> pageData = [
    {
      'image': 'assets/models/splash.png',
      'title': 'Fresh Groceries',
      'subtitle': 'Delivered to your Doorstep',
    },
    {
      'image': 'assets/models/delevered.png',
      'title': 'Fast Delivery',
      'subtitle': 'Get your order within 30 minutes',
    },
    {
      'image': 'assets/models/payment.png',
      'title': 'Secure Payment',
      'subtitle': 'Secure online payment methods',
    },
  ];


  var currentPage = 0.obs;

  final pageController = PageController();

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
