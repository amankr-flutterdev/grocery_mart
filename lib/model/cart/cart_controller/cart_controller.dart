import 'package:get/get.dart';
import '../../home/home_controller/home_controller.dart';

class CartController extends GetxController {
  RxString checkoutImage = ''.obs;

  void setCheckoutImage(String image) {
    checkoutImage.value = image;
  }
  final HomeController homeController = Get.find<HomeController>();

  double get subtotal {
    double total = 0.0;
    for (var item in homeController.dailyEssentials) {
      total += item.price * item.count.value;
    }
    return total;
  }

  double get deliveryFee {
    return subtotal > 0 && subtotal < 200 ? 30.0 : 0.0;
  }

  double get grandTotal {
    return subtotal + deliveryFee;
  }

  void incrementItem(int index) {
    homeController.incrementCart(index);
  }

  void decrementItem(int index) {
    homeController.decrementCart(index);
  }

  void removeItem(int index) {
    if (homeController.dailyEssentials[index].count.value > 0) {
      homeController.cartItemCount.value -=
          homeController.dailyEssentials[index].count.value;

      homeController.dailyEssentials[index].count.value = 0;

      if (homeController.cartItemCount.value < 0) {
        homeController.cartItemCount.value = 0;
      }
    }
  }

  void clearCart() {
    for (var item in homeController.dailyEssentials) {
      item.count.value = 0;
    }
    homeController.cartItemCount.value = 0;
  }

}