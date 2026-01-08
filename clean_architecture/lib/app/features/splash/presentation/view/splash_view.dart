import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../shared/shared.dart';
import '../controller/splash_controller.dart';
import '../state/splash_state.dart';

/// Splash screen view.
/// Displays loading indicator and app branding.
class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(child: Obx(() => _buildContent())),
    );
  }

  Widget _buildContent() {
    final state = controller.state.value;

    switch (state.status) {
      case SplashStateStatus.initial:
      case SplashStateStatus.loading:
      case SplashStateStatus.initialized:
        return _buildLoadingContent();
      case SplashStateStatus.error:
        return _buildErrorContent(
          state.errorMessage ?? ErrorStrings.unknownError,
        );
    }
  }

  Widget _buildLoadingContent() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // App Logo placeholder
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(24),
          ),
          child: const Icon(
            Icons.architecture,
            size: 64,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: 32),
        // App Name
        Text(
          AppStrings.appName,
          style: AppTextStyles.h3.copyWith(color: AppColors.white),
        ),
        const SizedBox(height: 48),
        // Loading indicator
        const AppLoadingIndicator(color: AppColors.white, size: 32),
        const SizedBox(height: 16),
        // Loading text
        Text(
          CommonStrings.splashLoading,
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.white.withAlpha(200),
          ),
        ),
      ],
    );
  }

  Widget _buildErrorContent(String errorMessage) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.error_outline, size: 64, color: AppColors.white),
        const SizedBox(height: 16),
        Text(
          errorMessage,
          style: AppTextStyles.bodyLarge.copyWith(color: AppColors.white),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        AppSecondaryButton(
          text: AppStrings.retry,
          onPressed: controller.retry,
          width: 150,
        ),
      ],
    );
  }
}
