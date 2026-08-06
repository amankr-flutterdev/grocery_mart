import 'package:get/get.dart';
import '../../signup/signup_controller/signup_controller.dart';
import '../login_controller/login_controller.dart';

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginController>(() => LoginController());
    Get.lazyPut<SignupController>(() => SignupController());
  }
}
