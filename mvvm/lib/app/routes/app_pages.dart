import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'app_routes.dart';
import '../features/splash/binding/splash_binding.dart';
import '../features/splash/view/splash_view.dart';
import '../features/login/binding/login_binding.dart';
import '../features/login/view/login_view.dart';
import '../features/signup/binding/signup_binding.dart';
import '../features/signup/view/signup_view.dart';
import '../shared/widgets/app_layout.dart';

/// Application pages configuration
/// Maps routes to views with their bindings
class AppPages {
  AppPages._();

  /// All application pages
  static final List<GetPage> pages = [
    // Splash
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
      binding: SplashBinding(),
      transition: Transition.fade,
    ),

    // Login
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: LoginBinding(),
      transition: Transition.fadeIn,
    ),

    // Signup
    GetPage(
      name: AppRoutes.signup,
      page: () => const SignupView(),
      binding: SignupBinding(),
      transition: Transition.fadeIn,
    ),
  ];

  /// Unknown route (404)
  static GetPage get unknownRoute => GetPage(
        name: AppRoutes.notFound,
        page: () => const _NotFoundPage(),
      );
}

/// 404 Not Found page widget
class _NotFoundPage extends StatelessWidget {
  const _NotFoundPage();

  @override
  Widget build(BuildContext context) {
    return const AppLayout(
      body: Center(
        child: Text('Page Not Found'),
      ),
    );
  }
}
