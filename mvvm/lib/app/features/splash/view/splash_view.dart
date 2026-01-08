import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../viewmodel/splash_viewmodel.dart';
import '../../../shared/styles/app_colors.dart';
import '../../../shared/styles/app_spacing.dart';
import '../../../shared/styles/app_typography.dart';
import '../../../shared/strings/app_strings.dart';
import '../../../shared/widgets/app_loading_indicator.dart';

/// Splash screen view
/// Displays app branding and loading indicator
class SplashView extends GetView<SplashViewModel> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: GestureDetector(
          onTap: controller.skipSplash,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppSpacing.screenPadding),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(),
                
                // App logo placeholder
                const _SplashLogo(),
                
                const SizedBox(height: AppSpacing.lg),
                
                // App name
                Text(
                  AppStrings.appName,
                  style: AppTypography.h1.copyWith(
                    color: AppColors.textOnPrimary,
                  ),
                ),
                
                const SizedBox(height: AppSpacing.xs),
                
                // Tagline
                Text(
                  AppStrings.appTagline,
                  style: AppTypography.bodyMedium.copyWith(
                    color: AppColors.textOnPrimary.withAlpha(200),
                  ),
                ),
                
                const Spacer(),
                
                // Loading indicator
                const AppLoadingIndicator(
                  color: AppColors.textOnPrimary,
                ),
                
                const SizedBox(height: AppSpacing.md),
                
                // Countdown (optional)
                Obx(() => Text(
                      'Loading... ${controller.countdown.value}s',
                      style: AppTypography.caption.copyWith(
                        color: AppColors.textOnPrimary.withAlpha(150),
                      ),
                    )),
                
                const SizedBox(height: AppSpacing.xl),
                
                // Tap to skip hint
                Text(
                  'Tap anywhere to skip',
                  style: AppTypography.caption.copyWith(
                    color: AppColors.textOnPrimary.withAlpha(100),
                  ),
                ),
                
                const SizedBox(height: AppSpacing.lg),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Splash logo widget
class _SplashLogo extends StatelessWidget {
  const _SplashLogo();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        color: AppColors.textOnPrimary,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(50),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: const Center(
        child: Icon(
          Icons.architecture,
          size: 60,
          color: AppColors.primary,
        ),
      ),
    );
  }
}
