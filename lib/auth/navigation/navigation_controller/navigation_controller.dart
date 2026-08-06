import 'package:get/get.dart';

class NavigationController extends GetxController {
  final RxInt currentIndex = 0.obs;

  final RxBool showBottomBar = true.obs;

  void changeIndex(int index) {
    currentIndex.value = index;
  }

  void hideBottomBar() {
    showBottomBar.value = false;
  }

  void showBar() {
    showBottomBar.value = true;
  }
}