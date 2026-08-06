import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../verification_controller/verification_controller.dart';

class VerificationScreen extends StatefulWidget {
  const VerificationScreen({super.key});

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  late String phoneNumber;

  @override
  void initState() {
    super.initState();
    phoneNumber = Get.arguments ?? "+91 0000000000";
  }

  void _showEditNumberDialog() {
    final TextEditingController newPhoneController = TextEditingController();

    if (phoneNumber.startsWith("+91")) {
      newPhoneController.text = phoneNumber.replaceFirst("+91", "").trim();
    }

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Dialog.fullscreen(
          child: Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              backgroundColor: Colors.white,
              elevation: 0,
              title: const Text(
                "Change Mobile Number",
                style: TextStyle(color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 20),
              ),
              leading: IconButton(
                icon: const Icon(Icons.close, color: Colors.black),
                onPressed: () => Navigator.pop(context),
              ),
            ),
            body: Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: 24.0, vertical: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Enter your new mobile number to receive a new verification code.",
                    style: TextStyle(
                        color: Colors.grey, fontSize: 15, height: 1.4),
                  ),
                  const SizedBox(height: 25),
                  TextField(
                    controller: newPhoneController,
                    keyboardType: TextInputType.phone,
                    maxLength: 10,
                    autofocus: true,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(10),
                    ],
                    decoration: InputDecoration(
                      counterText: "",
                      hintText: "Enter new mobile number",
                      prefixText: "+91 ",
                      prefixStyle: const TextStyle(color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 16),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.grey.shade300,
                            width: 1.5),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Colors.green,
                            width: 2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 35),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: () {
                        if (newPhoneController.text
                            .trim()
                            .length == 10) {
                          setState(() {
                            phoneNumber =
                            "+91 ${newPhoneController.text.trim()}";
                          });
                          Navigator.pop(context);
                        } else {
                          Get.snackbar(
                            "Invalid Number",
                            "Please enter exactly 10 digits",
                            snackPosition: SnackPosition.BOTTOM,
                            backgroundColor: Colors.red,
                            colorText: Colors.white,
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius
                            .circular(12)),
                      ),
                      child: const Text(
                          "Update & Resend OTP", style: TextStyle(color: Colors
                          .white, fontSize: 16, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<VerificationController>();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              Image.asset(
                'assets/models/otp.png',
                height: 200,
                width: 200,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 30),
              const Text(
                'Verify Your Phone Number',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF006400),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Enter the 6-digit code sent to',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment:MainAxisAlignment.center,
                children: [
                  Text(
                    phoneNumber,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: _showEditNumberDialog,
                    child: const Text(
                      'Edit',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(6, (index) {
                  return SizedBox(
                    width: 45,
                    child: TextField(
                      controller: controller.otpControllers[index],
                      focusNode: controller.focusNodes[index],
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      maxLength: 1,
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold),
                      decoration: InputDecoration(
                        counterText: '',
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                              color: Colors.grey.shade300, width: 1.5),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                              color: Colors.green, width: 2),
                        ),
                      ),
                      onChanged: (value) {
                        if (value.isNotEmpty && index < 5) {
                          controller.focusNodes[index + 1].requestFocus();
                        } else if (value.isEmpty && index > 0) {
                          controller.focusNodes[index - 1].requestFocus();
                        }
                      },
                    ),
                  );
                }),
              ),
              const SizedBox(height: 25),
              Obx(() =>
              controller.secondsRemaining.value > 0
                  ? Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Resend code in ',
                    style: TextStyle(color: Colors.grey),
                  ),
                  Text(
                    controller.timerText,
                    style: const TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              )
                  : const SizedBox.shrink()),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: Obx(() =>
                    ElevatedButton(
                      onPressed: controller.isLoading.value ? null : () =>
                          controller.verifyOtp(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF008000),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),),),
                      child: controller.isLoading.value
                          ? const SizedBox(height: 24,
                        width: 24,
                        child: CircularProgressIndicator(
                          color: Colors.white, strokeWidth: 2.5,),)
                          : const Text('Verify & Continue', style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,),),)),),
              const SizedBox(height: 20),
              const SizedBox(height: 40),
              Container(padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.green.shade50.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(12),),
                child: Row(children: [
                  Container(padding: const EdgeInsets.all(6),
                    decoration: const BoxDecoration(
                      color: Colors.green, shape: BoxShape.circle,),
                    child: const Icon(
                        Icons.check, color: Colors.white, size: 16),),
                  const SizedBox(width: 16),
                  Expanded(child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Secure Verification', style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.black87,),),
                      const SizedBox(height: 4),
                      Text(
                        'Your information is safe with us and will never be shared.',
                        style: TextStyle(
                          fontSize: 14, color: Colors.grey.shade600,),),
                    ],),),
                ],),),
            ],),),),);
  }
}