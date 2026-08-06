import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BankOfferModel {
  final String bankName;
  final String logoText;
  final String logoPath;
  final String discount;
  final String minOrder;
  final String code;
  final int colorHex;

  BankOfferModel({
    required this.bankName,
    required this.logoText,
    required this.logoPath,
    required this.discount,
    required this.minOrder,
    required this.code,
    required this.colorHex,
  });
}

class BannerModel {
  final String tag;
  final String title;
  final String subtitle;
  final String imagePath;
  final int bgColorHex;

  BannerModel({
    required this.tag,
    required this.title,
    required this.subtitle,
    required this.imagePath,
    required this.bgColorHex,
  });
}

class TopOfferModel {
  final String logoPath;
  final String title;
  final String subtitle;
  final String code;
  final String validity;
  final String iconType;

  TopOfferModel({
    required this.title,
    required this.subtitle,
    required this.code,
    required this.validity,
    required this.iconType,
    required this.logoPath
});
}

class OfferController extends GetxController {
  late PageController pageController;
  Timer? timer;
  var currentPage = 0.obs;

  final List<BankOfferModel> bankOffers = [
    BankOfferModel(
      bankName: 'HDFC Bank',
      logoText: 'HDFC',
      logoPath: 'assets/models/HDFC.png',
      discount: '10% Instant Discount',
      minOrder: 'on orders above ₹999',
      code: 'HDFC10',
      colorHex: 0xFFFFFFFF
    ),
    BankOfferModel(
      bankName: 'ICICI Bank',
      logoText: 'ICICI',
      logoPath: 'assets/models/ICICI.png',
      discount: '10% Instant Discount',
      minOrder: 'on orders above ₹999',
      code: 'ICICI10',
      colorHex: 0xFFFFFFFF,
    ),
    BankOfferModel(
      bankName: 'SBI Card',
      logoText: 'SBI',
      logoPath: 'assets/models/SBI.png',
      discount: '7.5% Instant Discount',
      minOrder: 'on orders above ₹799',
      code: 'SBI75',
      colorHex: 0xFFFFFFFF,
    ),
    BankOfferModel(
      bankName: 'Axis Bank',
      logoText: 'Axis',
      logoPath: 'assets/models/AXIS.png',
      discount: '10% Instant Discount',
      minOrder: 'on orders above ₹999',
      code: 'AXIS10',
      colorHex: 0xFFFFFFFF,
    ),
  ];

  final List<TopOfferModel> topOffers = [
    TopOfferModel(logoPath: 'assets/models/500.png',title: 'Flat 30% OFF', subtitle: 'On orders above ₹1499', code: 'SAVE20', validity: 'Valid till 31 May 2025', iconType: 'percentage'),
    TopOfferModel(logoPath: 'assets/models/300.png',title: 'FREE Delivery', subtitle: 'On orders above ₹499', code: 'FREESHIP', validity: 'Valid till 31 May 2025', iconType: 'delivery'),
    TopOfferModel(logoPath: 'assets/models/400.png',title: 'Fresh items', subtitle: 'On all fruits & vegetables', code: 'FRUITS15', validity: 'Valid till 25 May 2025', iconType: 'fruits'),
    TopOfferModel(logoPath: 'assets/models/600.png',title: 'Buy 1 Get 1 FREE', subtitle: 'On selected products', code: 'No code required', validity: 'Valid till 25 May 2025', iconType: 'bogo'),
  ];

  final List<BannerModel> banners = [
    BannerModel(tag: 'BIG SAVINGS', title: 'Up to 50% OFF', subtitle: 'On all your favorite groceries', imagePath: 'assets/models/100.png', bgColorHex: 0xFFF1F8F5),
    BannerModel(tag: 'WEEKEND SPECIAL', title: 'Flat ₹100 Cashback', subtitle: 'On orders above ₹1499 using UPI', imagePath: 'assets/models/200.png', bgColorHex: 0xFFFFF8E1),
    BannerModel(tag: 'FRESH ARRIVALS', title: 'Buy 1 Get 1 FREE', subtitle: 'On organic fruits & farm vegetables', imagePath: 'assets/models/300.png', bgColorHex: 0xFFE3F2FD),
  ];

  @override
  void onInit() {
    super.onInit();
    pageController = PageController(initialPage: 0);
    startAutoScroll();
  }

  void startAutoScroll() {
    timer = Timer.periodic(const Duration(milliseconds: 1800), (Timer t) {
      if (pageController.hasClients) {
        int nextPage = pageController.page!.toInt() + 1;
        if (nextPage >= banners.length) nextPage = 0;
        pageController.animateToPage(nextPage, duration: const Duration(milliseconds: 400), curve: Curves.easeInOut);
      }
    });
  }

  @override
  void onClose() {
    timer?.cancel();
    pageController.dispose();
    super.onClose();
  }
}
