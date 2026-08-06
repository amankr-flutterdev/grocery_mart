import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SettingsController extends GetxController {
  // Global States
  var isDarkTheme = false.obs;
  var currentLanguage = 'English'.obs;
  var currentCurrency = 'INR (₹)'.obs;
  var notificationStatus = 'All Enabled'.obs;

  // Real text controllers for information dialog editing
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController confirmPasswordController;

  @override
  void onInit() {
    super.onInit();
    nameController = TextEditingController(text: "Aman");
    emailController = TextEditingController(text: "aman@gmail.com");
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
  }

  // 1. Personal Information Bottom Sheet (2 Input Fields Layout)
  void openPersonalInformationSheet() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Text(
                'Personal Information',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Edit Name',
                isDense: true,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: 'Edit Email',
                isDense: true,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Get.back();
                  _showToast('Personal Information Updated');
                },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                child: const Text(
                  'Save Details',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 2. Change Password Bottom Sheet (2 Input Fields Layout)
  void openChangePasswordSheet() {
    passwordController.clear();
    confirmPasswordController.clear();
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Text(
                'Change Password',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'New Password',
                isDense: true,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: confirmPasswordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Confirm Password',
                isDense: true,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Get.back();
                  _showToast('Password Changed Successfully');
                },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                child: const Text(
                  'Update Password',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 3. Notification Settings Bottom Sheet (2 Selection Options Layout)
  void openNotificationSelection() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Notification Settings',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 16),
            ListTile(
              title: const Text(
                'All Enabled',
                style: TextStyle(color: Colors.black),
              ),
              trailing: notificationStatus.value == 'All Enabled'
                  ? const Icon(Icons.check, color: Colors.green)
                  : null,
              onTap: () {
                notificationStatus.value = 'All Enabled';
                Get.back();
                _showToast('All notifications enabled');
              },
            ),
            ListTile(
              title: const Text(
                'Mute All',
                style: TextStyle(color: Colors.black),
              ),
              trailing: notificationStatus.value == 'Mute All'
                  ? const Icon(Icons.check, color: Colors.green)
                  : null,
              onTap: () {
                notificationStatus.value = 'Mute All';
                Get.back();
                _showToast('All notifications muted');
              },
            ),
          ],
        ),
      ),
    );
  }

  // 4. Language Bottom Sheet (2 Selection Options Layout)
  void openLanguageSelection() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Choose Language',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 16),
            ListTile(
              title: const Text(
                'English',
                style: TextStyle(color: Colors.black),
              ),
              trailing: currentLanguage.value == 'English'
                  ? const Icon(Icons.check, color: Colors.green)
                  : null,
              onTap: () {
                currentLanguage.value = 'English';
                Get.back();
                _showToast('Language changed to English');
              },
            ),
            ListTile(
              title: const Text(
                'Hindi (हिंदी)',
                style: TextStyle(color: Colors.black),
              ),
              trailing: currentLanguage.value == 'Hindi'
                  ? const Icon(Icons.check, color: Colors.green)
                  : null,
              onTap: () {
                currentLanguage.value = 'Hindi';
                Get.back();
                _showToast('Language changed to Hindi');
              },
            ),
          ],
        ),
      ),
    );
  }

  // 5. Currency Bottom Sheet (2 Selection Options Layout)
  void openCurrencySelection() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Select Currency',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 16),
            ListTile(
              title: const Text(
                'INR (₹)',
                style: TextStyle(color: Colors.black),
              ),
              trailing: currentCurrency.value == 'INR (₹)'
                  ? const Icon(Icons.check, color: Colors.green)
                  : null,
              onTap: () {
                currentCurrency.value = 'INR (₹)';
                Get.back();
                _showToast('Currency changed to INR');
              },
            ),
            ListTile(
              title: const Text(
                'USD (\$)',
                style: TextStyle(color: Colors.black),
              ),
              trailing: currentCurrency.value == 'USD (\$)'
                  ? const Icon(Icons.check, color: Colors.green)
                  : null,
              onTap: () {
                currentCurrency.value = 'USD (\$)';
                Get.back();
                _showToast('Currency changed to USD');
              },
            ),
          ],
        ),
      ),
    );
  }

  // 6. Theme Bottom Sheet (2 Selection Options Layout)
  void openThemeSelection() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Select Theme',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 16),
            ListTile(
              title: const Text(
                'Light Mode',
                style: TextStyle(color: Colors.black),
              ),
              trailing: isDarkTheme.value == false
                  ? const Icon(Icons.check, color: Colors.green)
                  : null,
              onTap: () {
                isDarkTheme.value = false;
                Get.changeTheme(ThemeData.light());
                Get.back();
                _showToast('Theme switched to Light Mode');
              },
            ),
            ListTile(
              title: const Text(
                'Dark Mode',
                style: TextStyle(color: Colors.black),
              ),
              trailing: isDarkTheme.value == true
                  ? const Icon(Icons.check, color: Colors.green)
                  : null,
              onTap: () {
                isDarkTheme.value = true;
                Get.changeTheme(ThemeData.dark());
                Get.back();
                _showToast('Theme switched to Dark Mode');
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showToast(String message) {
    Get.rawSnackbar(
      messageText: Text(
        message,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
      backgroundColor: Colors.green.shade700,
      snackPosition: SnackPosition.TOP,
      duration: const Duration(milliseconds: 900),
      margin: const EdgeInsets.all(12),
      borderRadius: 8,
    );
  }
  onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
