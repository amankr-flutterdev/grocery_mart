import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../splash_controller/splash_controller.dart';

class SplashScreen extends GetWidget<SplashController> {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FBF9),
      body: SafeArea(
        child: Stack(
          children: [
            Center(
              child: FadeTransition(
                opacity: controller.fadeAnimation,
                child: ScaleTransition(
                  scale: controller.scaleAnimation,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 280,
                        height: 280,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(0xFFEAF5EA).withOpacity(0.6),
                        ),
                        child: Center(
                          child: Image.asset(
                            'assets/models/splash.png',
                            width: 240,
                            height: 240,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      const SizedBox(height: 40),
                      RichText(
                        text: const TextSpan(
                          style: TextStyle(
                            fontSize: 42,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                          children: [
                            TextSpan(
                              text: 'Grocery',
                              style: TextStyle(color: Color(0xFF046A38)),
                            ),
                            TextSpan(
                              text: 'Mart',
                              style: TextStyle(color: Color(0xFF4CD04C)),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 40),
                        child: Text(
                          'Fresh Groceries\nDelivered to your Doorstep',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            color: Color(0xFF666666),
                            height: 1.4,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 90,
              left: 80,
              right: 80,
              child: FadeTransition(
                opacity: controller.fadeAnimation,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: const LinearProgressIndicator(
                    minHeight: 4,
                    backgroundColor: Color(0xFFEAF5EA),
                    valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF046A38)),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}