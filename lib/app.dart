import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'core/theme/app_theme.dart';
import 'routes/app_pages.dart';
import 'presentation/controllers/auth/auth_controller.dart';


class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'India Cart',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: _getInitialRoute(),
      getPages: AppPages.routes,
      defaultTransition: Transition.fade,
    );
  }

  String _getInitialRoute() {
    // Check if AuthController is already initialized
    if (Get.isRegistered<AuthController>()) {
      final authController = Get.find<AuthController>();
      return authController.isLoggedIn.value ? Routes.HOME : Routes.LOGIN;
    } else {
      // If not initialized yet, default to login
      return Routes.LOGIN;
    }
  }
}
