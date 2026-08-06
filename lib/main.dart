import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'model/theme/theme_controller/theme_controller.dart';
import 'model/theme/theme_screen/theme_screen.dart';
import 'routes/app_pages.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  Get.put(ThemeController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ThemeController>();

    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: controller.themeMode.value,
      initialRoute: AppPages.initial,
      getPages: AppPages.routes,
    );
  }
}