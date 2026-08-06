import 'package:get/get.dart';
import '../../login/login_controller/login_controller.dart';
import '../signup_controller/signup_controller.dart';

class SignupBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SignupController>(() => SignupController());
    Get.lazyPut<LoginController>(() => LoginController());
  }
}
