import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../../model/category/category_screen/category_screen.dart';
import '../../../model/home/home_screen/home_screen.dart';
import '../../../model/offer/offer_screen/offer_screen.dart';
import '../../../model/profile/profile_screen/profile_screen.dart';
import '../../../model/wishlist/wishlist_screen/wishlist_screen.dart';
import '../navigation_controller/navigation_controller.dart';

class NavigationScreen extends GetWidget<NavigationController> {
  const NavigationScreen({super.key});

  Future<void> requestNotificationPermission() async {
    final status = await Permission.notification.request();

    if (status.isGranted) {
      print("Notification Permission Granted");
    } else if (status.isDenied) {
      print("Notification Permission Denied");
    } else if (status.isPermanentlyDenied) {
      openAppSettings();
    }
  }
  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      HomeScreen(),

      CategoryScreen(),

      OfferScreen(),

      WishlistScreen(),

      // ProfileScreen(),

    ];
    return Obx(
      () => Scaffold(
        extendBody: true,
        backgroundColor: Colors.transparent,
        body: Stack(
          children: [
            pages[controller.currentIndex.value],
            if (controller.showBottomBar.value)
              Positioned(left: 0, right: 0, bottom: 0, child: _bottomBar()),
          ],
        ),
      ),
    );
  }

  Widget _bottomBar() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(30),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          height: 110,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(30)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              item(Icons.home_rounded, "Home", 0),
              item(Icons.grid_view_rounded, "Category", 1),
              item(Icons.local_offer_rounded, "Offers", 2),
              item(Icons.favorite_rounded, "Wishlist", 3),
              item(Icons.person_rounded, "Profile", 4),
            ],
          ),
        ),
      ),
    );
  }

  Widget item(IconData icon, String title, int index) {
    return GestureDetector(
      onTap: () {
        if (index == 4) {
          Get.to(() => ProfileScreen());
        } else {
          controller.changeIndex(index);
        }
      },
      child: Obx(() {
        bool selected = controller.currentIndex.value == index;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          transform: Matrix4.translationValues(0, selected ? -18 : 0, 0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  color: selected
                      ? const Color(0xff2DBE60)
                      : Colors.transparent,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: selected ? Colors.white : Colors.black54,
                ),
              ),
              const SizedBox(height: 5),
              Text(title),
            ],
          ),
        );
      }),
    );
  }}
