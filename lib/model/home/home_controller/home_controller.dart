import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../qr/qr_screen/qr_screen.dart';

class GroceryItem {
  final String name;
  final int price;
  final int oldPrice;
  final String qty;
  final String discount;
  final String assetPath;
  final String category;

  var count = 0.obs;

  GroceryItem({
    required this.name,
    required this.price,
    required this.oldPrice,
    required this.qty,
    required this.discount,
    required this.assetPath,
    required this.category,
  });
}

class HomeController extends GetxController {

  var selectedAddress = 'Lucknow,Uttar Pradesh'.obs;
  var currentNavIndex = 0.obs;
  var cartItemCount = 0.obs;
  var isBottomBarVisible = true.obs;
  var notificationCount = 2.obs;

  Future<void> refreshHome() async {
    await Future.delayed(const Duration(seconds: 2));

    // API call ya data reload
    update();
  }

  var hintTexts = [
    'Search for vegetables, fruits, groceries...',
    'Search for fresh milk, brown bread, eggs...',
    'Search for household, organic staples...',
  ];
  var currentHintText = 'Search for vegetables, fruits, groceries...'.obs;
  Timer? hintTimer;
  int hintIndex = 0;

  var categories = [
    {'name': 'Vegetables', 'icon': 'assets/models/vegetable.png', 'color': Color(0xFFF1FDF4)},
    {'name': 'Fruits', 'icon': 'assets/models/fruit.png', 'color': Color(0xFFFFFBEB)},
    {'name': 'Dairy &\nEggs', 'icon': 'assets/models/dairy.png', 'color': Color(0xFFEFF6FF)},
    {'name': 'Groceries', 'icon': 'assets/models/groce.png', 'color': Color(0xFFFFF7ED)},
    {'name': 'Household', 'icon': 'assets/models/house.png', 'color': Color(0xFFF0FDFA)},
  ];


  var dailyEssentials = <GroceryItem>[
    GroceryItem(
      name: 'Potato',
      price: 17,
      oldPrice: 20,
      qty: '1 kg',
      discount: '15% OFF',
      assetPath: 'assets/models/potato.jpg',
      category: 'Vegetables',
    ),
    GroceryItem(
      name: 'Tomato',
      price: 19,
      oldPrice: 24,
      qty: '1 kg',
      discount: '20% OFF',
      assetPath: 'assets/models/tomato.webp',
      category: 'Vegetables',
    ),
    GroceryItem(
      name: 'Onion',
      price: 22,
      oldPrice: 24,
      qty: '1 kg',
      discount: '10% OFF',
      assetPath: 'assets/models/onion.jpg',
      category: 'Vegetables',
    ),
    GroceryItem(
      name: 'Cauliflower',
      price: 29,
      oldPrice: 35,
      qty: '1 piece',
      discount: '17% OFF',
      assetPath: 'assets/models/califlower.jpg',
      category: 'Vegetables',
    ),
    GroceryItem(
      name: 'Cabbage',
      price: 18,
      oldPrice: 22,
      qty: '1 piece',
      discount: '18% OFF',
      assetPath: 'assets/models/cabbage.jpg',
      category: 'Vegetables',
    ),
    GroceryItem(
      name: 'Green Peas',
      price: 45,
      oldPrice: 55,
      qty: '500 g',
      discount: '18% OFF',
      assetPath: 'assets/models/greenpea.webp',
      category: 'Vegetables',
    ),
    GroceryItem(
      name: 'Carrot',
      price: 25,
      oldPrice: 30,
      qty: '500 g',
      discount: '16% OFF',
      assetPath: 'assets/models/carrot.webp',
      category: 'Vegetables',
    ),
    GroceryItem(
      name: 'Lady Finger',
      price: 32,
      oldPrice: 40,
      qty: '500 g',
      discount: '20% OFF',
      assetPath: 'assets/models/laddyfinger.webp',
      category: 'Vegetables',
    ),
    GroceryItem(
      name: 'Capsicum',
      price: 28,
      oldPrice: 35,
      qty: '250 g',
      discount: '20% OFF',
      assetPath: 'assets/models/capsium.jpg',
      category: 'Vegetables',
    ),
    GroceryItem(
      name: 'Spinach',
      price: 15,
      oldPrice: 20,
      qty: '1 bunch',
      discount: '25% OFF',
      assetPath: 'assets/models/spinach.webp',
      category: 'Vegetables',
    ),
    GroceryItem(
      name: 'Coriander Leaves',
      price: 10,
      oldPrice: 12,
      qty: '100 g',
      discount: '16% OFF',
      assetPath: 'assets/models/corianderPlant.jpg',
      category: 'Vegetables',
    ),
    GroceryItem(
      name: 'Garlic',
      price: 40,
      oldPrice: 50,
      qty: '250 g',
      discount: '20% OFF',
      assetPath: 'assets/models/garlic.webp',
      category: 'Vegetables',
    ),
    GroceryItem(
      name: 'Ginger',
      price: 35,
      oldPrice: 45,
      qty: '250 g',
      discount: '22% OFF',
      assetPath: 'assets/models/ginger.webp',
      category: 'Vegetables',
    ),
    GroceryItem(
      name: 'Green Chilli',
      price: 15,
      oldPrice: 20,
      qty: '200 g',
      discount: '25% OFF',
      assetPath: 'assets/models/greenchilli.webp',
      category: 'Vegetables',
    ),
    GroceryItem(
      name: 'Bottle Gourd',
      price: 20,
      oldPrice: 26,
      qty: '1 piece',
      discount: '23% OFF',
      assetPath: 'assets/models/bottlegourd.jpg',
      category: 'Vegetables',
    ),
    GroceryItem(
      name: 'Bitter Gourd',
      price: 24,
      oldPrice: 30,
      qty: '500 g',
      discount: '20% OFF',
      assetPath: 'assets/models/bittergourd.jpg',
      category: 'Vegetables',
    ),
    GroceryItem(
      name: 'Cucumber',
      price: 30,
      oldPrice: 38,
      qty: '1 kg',
      discount: '21% OFF',
      assetPath: 'assets/models/cucumber.jpg',
      category: 'Vegetables',
    ),
    GroceryItem(
      name: 'Lemon',
      price: 20,
      oldPrice: 25,
      qty: '4 pieces',
      discount: '20% OFF',
      assetPath: 'assets/models/lemon.webp',
      category: 'Fruits',
    ),
    GroceryItem(
      name: 'Mushroom',
      price: 49,
      oldPrice: 60,
      qty: '1 pack',
      discount: '18% OFF',
      assetPath: 'assets/models/mushroom.jpg',
      category: 'Vegetables',
    ),
    GroceryItem(
      name: 'Sweet Potato',
      price: 35,
      oldPrice: 42,
      qty: '1 kg',
      discount: '16% OFF',
      assetPath: 'assets/models/sweetpotato.jpg',
      category: 'Vegetables',
    ),
  ].obs;

  @override
  void onInit() {
    super.onInit();
    startHintAnimation();
  }

  void startHintAnimation() {
    hintTimer = Timer.periodic(Duration(seconds: 3), (timer) {
      hintIndex = (hintIndex + 1) % hintTexts.length;
      currentHintText.value = hintTexts[hintIndex];
    });
  }

  void updateAddress(String newAddress) {
    selectedAddress.value = newAddress;
  }

  void incrementCart(int index) {
    dailyEssentials[index].count.value++;
    cartItemCount.value++;
  }

  void decrementCart(int index) {
    if (dailyEssentials[index].count.value > 0) {
      dailyEssentials[index].count.value--;
      cartItemCount.value--;
    }
  }

  void openLocationSheet() {
    Get.bottomSheet(
      Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Select Delivery Location',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E293B),
              ),
            ),
            SizedBox(height: 16),
            ListTile(
              leading: Icon(
                Icons.add_location_alt_outlined,
                color: Color(0xFF008000),
                size: 24,
              ),
              title: Text(
                'Add Live Location',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF008000),
                ),
              ),
              onTap: () {
                Get.back();
                openLiveMapDialog();
              },
            ),
            Divider(color: Colors.grey.shade200),
            ListTile(
              leading: Icon(Icons.location_on, color: Colors.grey),
              title: Text(
                'Varanasi, Uttar Pradesh',
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
              onTap: () {
                updateAddress('Varanasi, Uttar Pradesh');
                Get.back();
              },
            ),
            ListTile(
              leading: Icon(Icons.location_on, color: Colors.grey),
              title: Text(
                'Lucknow, Uttar Pradesh',
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
              onTap: () {
                updateAddress('Lucknow, Uttar Pradesh');
                Get.back();
              },
            ),
          ],
        ),
      ),
    );
  }

  void openLiveMapDialog() {
    Get.dialog(
      Dialog(
        insetPadding: EdgeInsets.all(16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        backgroundColor: Colors.white,
        child: Container(
          width: double.infinity,
          height: 450,
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Your Live Location',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.close, color: Colors.black),
                    onPressed: () => Get.back(),
                  ),
                ],
              ),
              Expanded(
                child: Container(
                  margin: EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Center(
                        child: Icon(
                          Icons.map_outlined,
                          size: 80,
                          color: Colors.grey.shade300,
                        ),
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.location_on,
                            size: 40,
                            color: Color(0xFF008000),
                          ),
                          SizedBox(height: 6),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            margin: EdgeInsets.symmetric(horizontal: 20),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                              boxShadow: [
                                BoxShadow(color: Colors.black, blurRadius: 4),
                              ],
                            ),
                            child: Text(
                              'House no 27,Chandanapura, Indira Nagar, Lucknow',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                width: double.infinity,
                height: 46,
                child: ElevatedButton(
                  onPressed: () {
                    updateAddress('Indira Nagar, Lucknow');
                    Get.back();
                    Get.snackbar(
                      'Location Updated',
                      'Live location set successfully',
                      snackPosition: SnackPosition.BOTTOM,
                      backgroundColor: Color(0xFFE8F5E9),
                      colorText: Color(0xFF008000),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF008000),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    'Confirm & Continue',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }

  void openNotificationSheet() {
    notificationCount.value = 0;
    Get.bottomSheet(
      Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Notifications',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E293B),
              ),
            ),
            SizedBox(height: 16),
            Text(
              'You have no new notifications',
              style: TextStyle(color: Colors.grey.shade600),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  void openQRScanner() {
    Get.to(
          () => QRScreen(),
      transition: Transition.fadeIn,
    );
  }

  void onQRScanned(String code) {
    Get.back();
    Get.snackbar(
      'Scan Successful',
      'Result: ' + code,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Color(0xFFE8F5E9),
      colorText: Color(0xFF008000),
    );
  }


  void openCategorySelection() {
    Get.bottomSheet(
      Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Choose Category View',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ElevatedButton(
                  onPressed: () => Get.back(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF008000),
                  ),
                  child: Text(
                    'Grid View',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                ElevatedButton(
                  onPressed: () => Get.back(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey.shade200,
                    elevation: 0,
                  ),
                  child: Text(
                    'List View',
                    style: TextStyle(color: Colors.black),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  onClose() {
    hintTimer?.cancel();
    super.onClose();
  }
}
