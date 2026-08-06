import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../auth/forgot password/forgotpass_binding/forgotpass_binding.dart';
import '../auth/forgot password/forgotpass_screen/forgotpass_screen.dart';
import '../auth/login/login_binding/login_binding.dart';
import '../auth/login/login_screen/login_screen.dart';
import '../auth/navigation/navigation_binding/navigation_binding.dart';
import '../auth/navigation/navigation_screen/navigation_screen.dart';
import '../auth/signup/signup_binding/signup_binding.dart';
import '../auth/signup/signup_screen/signup_screen.dart';
import '../auth/verification/verification_binding/verification_binding.dart';
import '../auth/verification/verification_screen/verification_screen.dart';
import '../model/address/address_binding/address_binding.dart';
import '../model/address/address_screen/address_screen.dart';
import '../model/category/category_binding/category_binding.dart';
import '../model/category/category_screen/category_screen.dart';
import '../model/checkout/checkout_controller/checkout_controller.dart';
import '../model/checkout/checkout_screen/checkout_screen.dart';
import '../model/home/home_binding/home_binding.dart';
import '../model/home/home_screen/home_screen.dart';
import '../model/intro/intro_binding/intro_binding.dart';
import '../model/intro/intro_screen/intro_screen.dart';
import '../model/offer/offer_binding/offer_binding.dart';
import '../model/offer/offer_screen/offer_screen.dart';
import '../model/onboarding/onboarding_binding/onboarding_binding.dart';
import '../model/onboarding/onboarding_screen/onboarding_screen.dart';
import '../model/order_success/order_success_binding/order_success_binding.dart';
import '../model/order_success/order_success_screen/order_success_screen.dart';
import '../model/payment/payment_binding/payment_binding.dart';
import '../model/payment/payment_screen/payment_screen.dart';
import '../model/profile/profile_binding/profile_binding.dart';
import '../model/profile/profile_screen/profile_screen.dart';
import '../model/splash/splash_binding/splash_binding.dart';
import '../model/splash/splash_screen/splash_screen.dart';
import '../model/track_order/track_order_binding/track_order_binding.dart';
import '../model/track_order/track_order_screen/track_order_screen.dart';
import '../model/wishlist/wishlist_binding/wishlist_binding.dart';
import '../model/wishlist/wishlist_screen/wishlist_screen.dart';
import 'app_routes.dart';

class AppPages {
  static const initial = AppRoutes.splash;
  static final routes = [
    GetPage(
      name: AppRoutes.splash,
      page: () => SplashScreen(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.boarding,
      page: () => OnboardingScreen(),
      binding: OnboardingBinding(),
    ),
    GetPage(
      name: AppRoutes.intro,
      page: () => IntroScreen(),
      binding: IntroBinding(),
    ),
    GetPage(
      name: AppRoutes.signup,
      page: () => SignupScreen(),
      binding: SignupBinding(),
    ),
    GetPage(
      name: AppRoutes.verification,
      page: () => VerificationScreen(),
      binding: VerificationBinding(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => LoginScreen(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: AppRoutes.nav,
      page: () => NavigationScreen(),
      binding: NavigationBinding(),
    ),
    GetPage(
      name: AppRoutes.forgot,
      page: () => ForgotPassScreen(),
      binding: ForgotPassBinding(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => HomeScreen(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: AppRoutes.category,
      page: () => CategoryScreen(),
      binding: CategoryBinding(),
    ),
    GetPage(
      name: AppRoutes.offer,
      page: () => OfferScreen(),
      binding: OfferBinding(),
    ),
    GetPage(
      name: AppRoutes.wishlist,
      page: () => WishlistScreen(),
      binding: WishlistBinding(),
    ),
    GetPage(
      name: AppRoutes.profile,
      page: () => ProfileScreen(),
      binding: ProfileBinding(),
    ),GetPage(
      name: AppRoutes.address,
      page: () => AddressScreen(),
      binding: AddressBinding(),
    ),
    GetPage(
      name: AppRoutes.cate,
      page: () => CategoryScreen(),
      binding: CategoryBinding(),
    ),
    GetPage(
      name: AppRoutes.checkout,
      page: () => CheckoutScreen(),
      binding: BindingsBuilder(() {
        Get.put(CheckoutController());
      }),
    ),
    GetPage(
      name: AppRoutes.payment,
      page: () => PaymentScreen(),
      binding: PaymentBinding(),
    ),GetPage(
      name: AppRoutes.ordersuccess,
      page: () => OrderSuccessScreen(),
      binding: OrderSuccessBinding(),
    ),GetPage(
      name: AppRoutes.trackorder,
      page: () => TrackOrderScreen(),
      binding: TrackOrderBinding(),
    ),
  ];
}
