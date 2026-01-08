import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../features/login/binding/login_binding.dart';
import '../features/login/presentation/view/login_view.dart';
import '../features/signup/binding/signup_binding.dart';
import '../features/signup/presentation/view/signup_view.dart';
import '../features/splash/binding/splash_binding.dart';
import '../features/splash/presentation/view/splash_view.dart';
import '../shared/shared.dart';
import 'app_routes.dart';

/// App pages configuration for GetX routing.
abstract class AppPages {
  AppPages._();

  /// Initial route.
  static const String initial = AppRoutes.initial;

  /// List of all app pages.
  static final List<GetPage> pages = [
    // Splash
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
      binding: SplashBinding(),
      transition: Transition.fade,
      transitionDuration: const Duration(milliseconds: 300),
    ),

    // Login
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: LoginBinding(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 300),
    ),

    // Signup
    GetPage(
      name: AppRoutes.signup,
      page: () => const SignupView(),
      binding: SignupBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 300),
    ),

    // Not Found (404)
    GetPage(
      name: AppRoutes.notFound,
      page: () => const NotFoundView(),
      transition: Transition.fade,
    ),
  ];

  /// Unknown route handler.
  static GetPage get unknownRoute =>
      GetPage(name: AppRoutes.notFound, page: () => const NotFoundView());
}

/// 404 Not Found View.
class NotFoundView extends StatelessWidget {
  const NotFoundView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 80, color: AppColors.grey),
            const SizedBox(height: 24),
            Text(
              '404',
              style: AppTextStyles.h1.copyWith(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 8),
            Text(
              'Page not found',
              style: AppTextStyles.bodyLarge.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 32),
            AppPrimaryButton(
              text: 'Go Home',
              width: 150,
              onPressed: () => Get.offAllNamed(AppRoutes.splash),
            ),
          ],
        ),
      ),
    );
  }
}
