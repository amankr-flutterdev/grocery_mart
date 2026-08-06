import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';

class WishlistItemModel {
  final String id;
  final String title;
  final String weight;
  final String rating;
  final String reviews;
  final String tag;
  final double currentPrice;
  final double originalPrice;
  final String imagePath;
  var isLiked = true.obs;

  WishlistItemModel({
    required this.id,
    required this.title,
    required this.weight,
    required this.rating,
    required this.reviews,
    required this.tag,
    required this.currentPrice,
    required this.originalPrice,
    required this.imagePath,
  });
}

class WishlistController extends GetxController {
  var isManageMode = false.obs;
  var wishlistItems = <WishlistItemModel>[].obs;
  var selectedItemIds = <String>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadInitialData();
  }

  void loadInitialData() {
    wishlistItems.assignAll([
      WishlistItemModel(id: '1', title: 'Apple Red', weight: '1 kg', rating: '4.6', reviews: '1.2K', tag: 'Fresh & Juicy', currentPrice: 149, originalPrice: 199, imagePath: 'assets/models/apple.jpg'),
      WishlistItemModel(id: '2', title: 'Banana', weight: '1 dozen', rating: '4.5', reviews: '953', tag: 'Naturally Sweet', currentPrice: 31, originalPrice: 35, imagePath: 'assets/models/banan.jpg'),
      WishlistItemModel(id: '3', title: 'Amul Milk', weight: '1 L', rating: '4.7', reviews: '812', tag: 'Pure & Healthy', currentPrice: 61, originalPrice: 68, imagePath: 'assets/models/milk.jpg'),
      WishlistItemModel(id: '4', title: 'Potato', weight: '1 kg', rating: '4.4', reviews: '672', tag: 'Farm Fresh', currentPrice: 17, originalPrice: 20, imagePath: 'assets/models/potato.jpg'),
      WishlistItemModel(id: '5', title: 'Onion', weight: '1 kg', rating: '4.3', reviews: '521', tag: 'Strong & Fresh', currentPrice: 22, originalPrice: 24, imagePath: 'assets/models/onion.jpg'),
      WishlistItemModel(id: '6', title: 'Daawat Basmati Rice', weight: '1 kg', rating: '4.8', reviews: '1.1K', tag: 'Extra Long Grains', currentPrice: 120, originalPrice: 135, imagePath: 'assets/models/rise.jpg'),
    ]);
  }

  void toggleManageMode() {
    isManageMode.value = !isManageMode.value;
    if (!isManageMode.value) {
      selectedItemIds.clear();
    }
  }

  void toggleItemSelection(String id) {
    if (selectedItemIds.contains(id)) {
      selectedItemIds.remove(id);
    } else {
      selectedItemIds.add(id);
    }
  }

  void toggleLike(WishlistItemModel item) {
    item.isLiked.value = !item.isLiked.value;
    if (!item.isLiked.value) {
      wishlistItems.removeWhere((element) => element.id == item.id);
      showDeleteSnackbar("${item.title} removed from wishlist");
    }
  }

  void deleteSelectedItems() {
    if (selectedItemIds.isNotEmpty) {
      int count = selectedItemIds.length;
      wishlistItems.removeWhere((item) => selectedItemIds.contains(item.id));
      selectedItemIds.clear();
      isManageMode.value = false;
      showDeleteSnackbar("$count items removed from wishlist");
    }
  }

  void showDeleteSnackbar(String message) {
    Get.rawSnackbar(
      messageText: Text(message, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
      backgroundColor: Colors.red.shade700,
      snackPosition: SnackPosition.TOP,
      duration: const Duration(milliseconds: 600),
      margin: const EdgeInsets.all(12),
      borderRadius: 8,
    );
  }

  void shareWishlistLink() {
    if (wishlistItems.isEmpty) return;
    String productList = wishlistItems.map((item) => "- ${item.title} (${item.weight})").join("\n");
    String shareMessage = "Hey! Check out my grocery wishlist items:\n\n$productList\n\nShop here: https://example.com";
    Share.share(shareMessage);
  }
}
