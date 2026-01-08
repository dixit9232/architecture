import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/splash_controller.dart';
import '../../../shared/styles/app_colors.dart';
import '../../../shared/styles/app_spacing.dart';
import '../../../shared/strings/app_strings.dart';
import '../../../shared/strings/common_strings.dart';

/// Splash screen view
/// Displays app branding and loading indicator
class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // App icon placeholder
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.black.withOpacity(0.2),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.flutter_dash,
                  size: 80,
                  color: AppColors.primary,
                ),
              ),

              const SizedBox(height: AppSpacing.xl),

              // App name
              const Text(
                AppStrings.appName,
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: AppColors.white,
                  letterSpacing: 1.5,
                ),
              ),

              const SizedBox(height: AppSpacing.sm),

              // App tagline
              const Text(
                AppStrings.appTagline,
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.white,
                  letterSpacing: 0.5,
                ),
              ),

              const SizedBox(height: AppSpacing.xxl),

              // Loading indicator
              const SizedBox(
                width: 40,
                height: 40,
                child: CircularProgressIndicator(
                  strokeWidth: 3,
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.white),
                ),
              ),

              const SizedBox(height: AppSpacing.md),

              // Loading message
              const Text(
                CommonStrings.splashMessage,
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.white,
                ),
              ),

              const SizedBox(height: AppSpacing.lg),

              // Countdown display
              Obx(
                () => Text(
                  '${controller.secondsRemaining.value}s',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.white.withOpacity(0.7),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
