import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/theme_controller/theme_controller.dart';
import '../setting_controller/setting_controller.dart';

class SettingsScreen extends GetView<SettingsController> {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final SettingsController settingsController = Get.put(SettingsController());
    final ThemeController themeController = Get.put(ThemeController());

    return Scaffold(
      backgroundColor: const Color(0xFFF9FBF9),
      appBar: AppBar(
        backgroundColor: Get.theme.cardColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.green),
          onPressed: () => Get.back(),
        ),
        centerTitle: true,
        title: Text(
          'Settings',
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle('Account Settings'),
              const SizedBox(height: 8),
              _buildSectionContainer([
                _buildListTile(
                  title: 'Personal Information',
                  icon: Icons.person_outline,
                  onTap: () =>
                      settingsController.openPersonalInformationSheet(),
                ),
                _buildDivider(),
                _buildListTile(
                  title: 'Change Password',
                  icon: Icons.lock_outline,
                  onTap: () => settingsController.openChangePasswordSheet(),
                ),
                _buildDivider(),
                _buildListTile(
                  title: 'Registered Mobile Number',
                  icon: Icons.phone_android_outlined,
                  onTap: () {},
                ),
                _buildDivider(),
                _buildListTile(
                  title: 'Email Address',
                  icon: Icons.mail_outline,
                  onTap: () {},
                ),
              ]),

              const SizedBox(height: 24),

              _buildSectionTitle('Preferences'),
              const SizedBox(height: 8),
              _buildSectionContainer([
                Obx(
                  () => _buildListTile(
                    title: 'Notification Settings',
                    icon: Icons.notifications_none_outlined,
                    trailingText: settingsController.notificationStatus.value,
                    onTap: () => settingsController.openNotificationSelection(),
                  ),
                ),
                _buildDivider(),
                Obx(
                  () => _buildListTile(
                    title: 'Language',
                    icon: Icons.language_outlined,
                    trailingText: settingsController.currentLanguage.value,
                    onTap: () => settingsController.openLanguageSelection(),
                  ),
                ),
                _buildDivider(),
                Obx(
                  () => _buildListTile(
                    title: 'Currency',
                    icon: Icons.currency_rupee_outlined,
                    trailingText: settingsController.currentCurrency.value,
                    onTap: () => settingsController.openCurrencySelection(),
                  ),
                ),
                _buildDivider(),
                Obx(
                  () => _buildListTile(
                    title: 'App Theme',
                    icon: Icons.palette_outlined,
                    trailingText: settingsController.isDarkTheme.value
                        ? 'Dark'
                        : 'Light',
                    onTap: () => settingsController.openThemeSelection(),
                  ),
                ),
              ]),

              const SizedBox(height: 24),
              _buildSectionTitle('More Settings'),
              const SizedBox(height: 8),
              _buildSectionContainer([
                _buildListTile(
                  title: 'Privacy Policy',
                  icon: Icons.shield_outlined,
                  onTap: () {},
                ),
                _buildDivider(),
                _buildListTile(
                  title: 'Terms & Conditions',
                  icon: Icons.description_outlined,
                  onTap: () {},
                ),
                _buildDivider(),
                _buildListTile(
                  title: 'About Us',
                  icon: Icons.info_outline,
                  onTap: () {},
                ),
                _buildDivider(),
                _buildListTile(
                  title: 'Log Out',
                  icon: Icons.logout,
                  isLogout: true,
                  onTap: () async {
                    Get.dialog(
                      Center(
                        child: Container(
                          padding: const EdgeInsets.all(24),
                          child: const CircularProgressIndicator(
                            color: Colors.green,
                            strokeWidth: 4,
                          ),
                        ),
                      ),
                      barrierDismissible: false,
                      barrierColor: Colors.black.withOpacity(0.3),
                    );
                    await Future.delayed(const Duration(seconds: 2));
                    Get.back();
                    Get.offAllNamed('/login');
                  },
                ),
              ]),
              const SizedBox(height: 16),
              Material(
                color: Get.theme.cardColor,
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade100),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: const BoxDecoration(
                          color: Color(0xFFE8F5E9),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.headset_mic_outlined,
                          color: Colors.green,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Need help?',
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            Text(
                              'Contact our support team',
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_ios,
                        size: 14,
                        color: Colors.grey.shade400,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.poppins(
        fontSize: 14,
        fontWeight: FontWeight.bold,
        color: Colors.green,
      ),
    );
  }

  Widget _buildSectionContainer(List<Widget> children) {
    return Material(
      color: Get.theme.cardColor,
      elevation: 0,
      borderRadius: BorderRadius.circular(12),
      clipBehavior: Clip.antiAlias,
      child: Column(children: children),
    );
  }

  Widget _buildListTile({
    required String title,
    required IconData icon,
    String trailingText = '',
    bool isLogout = false,
    required VoidCallback onTap,
  }) {
    return ListTile(
      dense: true,
      leading: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: isLogout
              ? Colors.red.withOpacity(0.05)
              : const Color(0xFFF1F8F5),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          color: isLogout ? Colors.red : Colors.green,
          size: 20,
        ),
      ),
      title: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: isLogout ? Colors.red : Colors.black87,
        ),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (trailingText.isNotEmpty)
            Text(
              trailingText,
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w500,
              ),
            ),
          const SizedBox(width: 8),
          Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey.shade400),
        ],
      ),
      onTap: onTap,
    );
  }

  Widget _buildDivider() {
    return Divider(
      height: 1,
      color: Colors.grey.shade100,
      indent: 55,
      endIndent: 16,
    );
  }
}
