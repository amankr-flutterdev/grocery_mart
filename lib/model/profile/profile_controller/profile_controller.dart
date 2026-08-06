import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';

import '../../../auth/navigation/navigation_controller/navigation_controller.dart';

class ProfileOptionModel {
  final String title;
  final int iconCode;
  final String route;
  final VoidCallback? onTap;

  ProfileOptionModel({
    required this.title,
    required this.iconCode,
    required this.route,
    this.onTap,
  });
}

class SupportOptionModel {
  final String title;
  final int iconCode;
  final String instruction;

  SupportOptionModel({
    required this.title,
    required this.iconCode,
    required this.instruction,
  });
}

class ProfileController extends GetxController {
  final NavigationController navController = Get.find<NavigationController>();
  var userName = 'Maurya Aman'.obs;
  var userPhone = '+91 9153872804'.obs;
  var userEmail = 'aman23@gmail.com'.obs;
  final String profileImage = 'assets/models/aman.png';

  var expandedSupportIndex = (-1).obs;

  late TextEditingController nameController;
  late TextEditingController phoneController;
  late TextEditingController emailController;

  late final List<ProfileOptionModel> accountOptions;

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      navController.hideBottomBar();
    });    nameController = TextEditingController(text: userName.value);
    phoneController = TextEditingController(text: userPhone.value);
    emailController = TextEditingController(text: userEmail.value);

    accountOptions = [
      ProfileOptionModel(
        title: 'My Orders',
        iconCode: 0xf05a1,
        route: '/orders',
      ),
      ProfileOptionModel(
        title: 'My Addresses',
        iconCode: 0xf202,
        route: '/address',
      ),
      ProfileOptionModel(
        title: 'Payment Methods',
        iconCode: 0xe19f,
        route: '/payments',
      ),
      ProfileOptionModel(
        title: 'Saved Items',
        iconCode: 0xe25b,
        route: '/wishlist',
      ),
      ProfileOptionModel(
        title: 'My Wallet',
        iconCode: 0xf0625,
        route: '/wallet',
      ),
      ProfileOptionModel(
        title: 'Refer & Earn',
        iconCode: 0xe13c,
        route: '/refer',
        onTap: () => _openReferBottomSheet(),
      ),
    ];
  }

  void _openReferBottomSheet() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const Text(
              'Refer & Earn 🎉',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 15),

            const SizedBox(height: 8),
            _buildStep(
              '1.Invite your friends by sharing your unique referral code or referral link.',
            ),
            const SizedBox(height: 5),

            _buildStep(
              '2.Your friend must register using your referral code and complete their first successful order.',
            ),
            const SizedBox(height: 5),

            _buildStep(
              '3.Once your friends first order is verified, both of you will receive the referral reward in your wallet.',
            ),
            const SizedBox(height: 5),

            _buildStep(
              '4.Refer as many friends as you want and keep earning exciting rewards with every successful referral.',
            ),
            const SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: () async {
                  final String appLink = "https://page.link";
                  final String referralCode =
                      "FC${userPhone.value.replaceAll('+91', '').trim()}";

                  final String shareMessage =
                      "Hey! Use my referral code *$referralCode* to get 10% off on your first grocery order at FreshCart. "
                      "Download the app now: $appLink";

                  try {
                    await Share.share(
                      shareMessage,
                      subject: 'FreshCart Referral Code',
                    );
                  } catch (e) {
                    Get.rawSnackbar(
                      message: "Could not open sharing options: $e",
                      backgroundColor: Colors.red.shade700,
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade700,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                icon: const Icon(Icons.share),
                label: const Text(
                  'Share Referral Link',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }

  Widget _buildStep(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Text(
        text,
        style: const TextStyle(fontSize: 14, color: Colors.black87),
      ),
    );
  }

  void updateControllers() {
    nameController.text = userName.value;
    phoneController.text = userPhone.value;
    emailController.text = userEmail.value;
  }

  void toggleSupportOption(int index) {
    if (expandedSupportIndex.value == index) {
      expandedSupportIndex.value = -1;
    } else {
      expandedSupportIndex.value = index;
    }
  }

  void saveDetails() {
    if (nameController.text.trim().isNotEmpty &&
        phoneController.text.trim().isNotEmpty &&
        emailController.text.trim().isNotEmpty) {
      userName.value = nameController.text.trim();
      userPhone.value = phoneController.text.trim();
      userEmail.value = emailController.text.trim();

      Get.back();

      Get.rawSnackbar(
        messageText: const Text(
          'Profile updated successfully',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.green.shade700,
        snackPosition: SnackPosition.TOP,
        duration: const Duration(milliseconds: 600),
        margin: const EdgeInsets.all(12),
        borderRadius: 8,
      );
    }
  }

  final List<SupportOptionModel> supportOptions = [
    SupportOptionModel(
      title: 'Term & Conditions',
      iconCode: 0xe30d,
      instruction:
          '''Welcome to Grocery Mart. By accessing or using our application, you agree to comply with the following Terms & Conditions. Please read them carefully before using our services.\n\n

1. Acceptance of Terms\n\n
By creating an account, browsing products, or placing an order through Grocery Mart, you agree to be bound by these Terms & Conditions, our Privacy Policy, and all applicable laws and regulations.\n\n

2. User Account\n\n
• Users must provide accurate and up-to-date information during registration.\n
• You are responsible for maintaining the confidentiality of your account credentials.\n
• You are responsible for all activities performed through your account.\n
• Grocery Mart reserves the right to suspend or terminate accounts involved in fraudulent or suspicious activities.\n\n

3. Product Information\n\n
• We strive to provide accurate product descriptions, images, and prices.\n
• Product images are for illustration purposes only and may differ from the actual product.\n
• Product availability is subject to stock availability.\n
• Prices may change without prior notice.\n\n

4. Orders\n\n
• Orders are confirmed only after successful payment or confirmation for Cash on Delivery (COD).\n
• Grocery Mart reserves the right to cancel any order due to pricing errors, stock unavailability, payment issues, or suspected fraud.\n
• Customers will be notified if an order cannot be fulfilled.\n\n

5. Payments\n\n
We accept multiple payment methods including:\n\n
• UPI\n
• Credit/Debit Cards\n
• Net Banking\n
• Digital Wallets\n
• Cash on Delivery (where available)\n\n
All online transactions are processed through secure payment gateways.\n\n

6. Delivery\n\n
• Delivery times are estimated and may vary due to weather, traffic, holidays, or unforeseen circumstances.\n
• Customers must provide a valid delivery address and contact number.\n
• Additional delivery charges may apply depending on the location or order value.\n\n

7. Cancellation Policy\n\n
• Orders can be cancelled before they are packed or dispatched.\n
• Once an order is shipped or out for delivery, cancellation may not be possible.\n
• Grocery Mart reserves the right to cancel orders under exceptional circumstances.\n\n

8. Return & Refund Policy\n\n
• Returns are accepted only for eligible products according to our Return Policy.\n
• Damaged, expired, incorrect, or missing products must be reported within 24 hours of delivery.\n
• Approved refunds are generally processed within 5–7 business days.\n\n

9. Offers & Promotions\n\n
• Promotional offers are available for a limited period.\n
• Coupons cannot be exchanged for cash.\n
• Grocery Mart reserves the right to modify or withdraw any offer without prior notice.\n
• Misuse of promotional offers may result in account suspension.\n\n

10. Refer & Earn\n\n
• Referral rewards are available only for genuine new users.\n
• Self-referrals, duplicate accounts, fake registrations, or fraudulent referrals are strictly prohibited.\n
• Grocery Mart reserves the right to cancel referral rewards if suspicious activity is detected.\n\n

11. User Responsibilities\n\n
Users agree not to:\n\n
• Provide false information.\n
• Use the app for illegal activities.\n
• Attempt unauthorized access to our systems.\n
• Upload harmful, offensive, or misleading content.\n
• Abuse promotional offers or referral programs.\n\n

12. Privacy\n\n
Your personal information is handled according to our Privacy Policy. We collect only the information necessary to provide our services and improve your shopping experience.\n\n

13. Intellectual Property\n\n
All logos, trademarks, graphics, content, images, and software available in Grocery Mart are the property of Grocery Mart or its licensors and may not be copied, modified, or distributed without prior written permission.\n\n

14. Limitation of Liability\n\n
Grocery Mart shall not be liable for any indirect, incidental, or consequential damages arising from:\n\n
• Delivery delays\n
• Product unavailability\n
• Payment gateway failures\n
• Technical issues beyond our control.\n
• Force majeure events such as natural disasters or government restrictions.\n\n

15. Account Suspension\n\n
We reserve the right to suspend or permanently terminate accounts that:\n\n
• Violate these Terms & Conditions.\n
• Engage in fraudulent activities.\n
• Misuse offers or referral programs.\n
• Harm the platform or other users.\n\n

16. Changes to Terms\n\n
Grocery Mart may update these Terms & Conditions at any time. Continued use of the application after changes are posted constitutes your acceptance of the updated Terms.\n\n

17. Governing Law\n\n
These Terms & Conditions shall be governed by and interpreted in accordance with the laws of India. Any disputes arising from the use of Grocery Mart shall be subject to the jurisdiction of the competent courts in India.\n\n

18. Contact Us\n\n
If you have any questions regarding these Terms & Conditions, please contact us:\n\n
Email: support@grocerymart.com\n
Phone: +91 9153872804\n\n

Thank You\n\n
Thank you for choosing Grocery Mart. We appreciate your trust and are committed to providing a safe, reliable, and convenient grocery shopping experience.''',
    ),
    SupportOptionModel(
      title: 'FAQs',
      iconCode: 0xe30a,
      instruction: '''Frequently Asked Questions (FAQs)\n\n

1. How do I place an order?\n
Browse products, add your desired items to the cart, proceed to checkout, choose your preferred payment method, and confirm your order.\n\n

2. How can I track my order?\n
Go to the "My Orders" section in the app to view the real-time status of your order.\n\n

3. Can I cancel my order?\n
Yes. Orders can be cancelled before they are packed or dispatched. Once the order is out for delivery, cancellation may not be possible.\n\n

4. What payment methods do you accept?\n
We accept UPI, Credit/Debit Cards, Net Banking, Digital Wallets, and Cash on Delivery (where available).\n\n

5. My payment failed but money was deducted. What should I do?\n
If the payment fails and the amount is deducted, it is usually refunded automatically within 3–7 business days. If not, please contact our support team.\n\n

6. How do I apply a coupon code?\n
At checkout, enter your coupon code in the "Apply Coupon" section before completing the payment.\n\n

7. Why is my coupon not working?\n
The coupon may have expired, not meet the minimum order value, or be applicable only to selected products.\n\n

8. Can I return or replace a product?\n
Yes. Eligible products can be returned or replaced according to our Return Policy. Please report damaged or incorrect items within 24 hours of delivery.\n\n

9. When will I receive my refund?\n
Approved refunds are generally processed within 5–7 business days, depending on your payment method.\n\n

10. What should I do if I receive a damaged or wrong product?\n
Please contact customer support within 24 hours and share your order details along with product photos for quick assistance.\n\n

11. How does Refer & Earn work?\n
Share your referral code with friends. When they sign up and complete their first successful order, both of you will receive the referral reward.\n\n

12. Is there a limit to referral rewards?\n
No. You can invite multiple friends and earn rewards for every eligible referral.\n\n

13. Can I change my delivery address after placing an order?\n
Yes, but only before your order has been dispatched.\n\n

14. What if a product is out of stock?\n
Out-of-stock products cannot be ordered until they are restocked.\n\n

15. How can I contact Grocery Mart support?\n
You can reach us through the Help & Support section, email us at support@grocerymart.com, or call our customer support number during business hours.\n\n

16. Is my personal information secure?\n
Yes. We use industry-standard security practices to protect your personal information and payment details.\n\n

17. Can I save multiple delivery addresses?\n
Yes. You can add, edit, and manage multiple delivery addresses from the Address section of your account.\n\n

18. Do you offer Cash on Delivery (COD)?\n
Yes. Cash on Delivery is available in selected serviceable locations.\n\n

19. What are your customer support hours?\n
Our customer support team is available Monday to Sunday from 9:00 AM to 9:00 PM.\n\n

20. How do I update my profile information?\n
Go to the Profile section, edit your personal details, and save the changes. Your updated information will be reflected in your account.''',
    ),
    SupportOptionModel(
      title: 'About GroceryMart',
      iconCode: 0xe33c,
      instruction: '''About Grocery Mart\n\n

Welcome to Grocery Mart, your trusted destination for fresh groceries and everyday essentials. We are committed to making grocery shopping simple, convenient, and affordable by delivering quality products directly to your doorstep.\n\n

At Grocery Mart, we carefully select fresh fruits, vegetables, dairy products, beverages, snacks, household essentials, personal care items, and much more from trusted suppliers to ensure the highest quality for our customers.\n\n

Our mission is to provide a fast, reliable, and hassle-free shopping experience through an easy-to-use mobile application, secure payment options, and timely delivery services.\n\n

Why Choose Grocery Mart?\n\n

• Fresh and high-quality products.\n
• Affordable prices and exciting daily offers.\n
• Fast and reliable doorstep delivery.\n
• Secure and multiple payment options.\n
• Easy order tracking and order history.\n
• Simple returns and refund process.\n
• 24/7 customer support for your convenience.\n\n

Our Vision\n\n

To become the most trusted online grocery shopping platform by offering exceptional service, quality products, and a seamless digital shopping experience for every customer.\n\n

Our Mission\n\n

We aim to save your time and make everyday shopping easier by providing fresh groceries, competitive prices, secure transactions, and dependable delivery—all in one place.\n\n

Customer Satisfaction\n\n

Your satisfaction is our highest priority. We continuously improve our services based on customer feedback to ensure every shopping experience is smooth, safe, and enjoyable.\n\n

Thank you for choosing Grocery Mart. We appreciate your trust and look forward to serving you with freshness, quality, and convenience every day.''',
    ),
  ];

  void logout() {
    Get.rawSnackbar(
      messageText: const Text(
        'Logged out successfully',
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
      backgroundColor: Colors.red.shade700,
      snackPosition: SnackPosition.TOP,
      duration: const Duration(milliseconds: 600),
      margin: const EdgeInsets.all(12),
      borderRadius: 8,
    );
  }

  @override
  void onClose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    navController.showBar();
    super.onClose();
  }
}
