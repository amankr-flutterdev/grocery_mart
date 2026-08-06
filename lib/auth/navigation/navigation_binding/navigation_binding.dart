import 'package:get/get.dart';
import '../../../model/category/category_controller/category_controller.dart';
import '../navigation_controller/navigation_controller.dart';
import '../../../model/home/home_controller/home_controller.dart';

class NavigationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NavigationController>(() => NavigationController());

    Get.lazyPut<HomeController>(() => HomeController());
    Get.lazyPut<CategoryController>(() => CategoryController());
  }
}