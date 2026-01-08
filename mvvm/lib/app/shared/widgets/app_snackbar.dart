import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../styles/app_colors.dart';
import '../styles/app_spacing.dart';

/// Centralized snackbar utility
class AppSnackbar {
  AppSnackbar._();

  /// Show success snackbar
  static void showSuccess(String message, {String? title}) {
    Get.snackbar(
      title ?? 'Success',
      message,
      backgroundColor: AppColors.success,
      colorText: AppColors.textOnPrimary,
      snackPosition: SnackPosition.TOP,
      margin: const EdgeInsets.all(AppSpacing.md),
      borderRadius: AppSpacing.radiusSm,
      duration: const Duration(seconds: 3),
      icon: const Icon(
        Icons.check_circle,
        color: AppColors.textOnPrimary,
      ),
    );
  }

  /// Show error snackbar
  static void showError(String message, {String? title}) {
    Get.snackbar(
      title ?? 'Error',
      message,
      backgroundColor: AppColors.error,
      colorText: AppColors.textOnPrimary,
      snackPosition: SnackPosition.TOP,
      margin: const EdgeInsets.all(AppSpacing.md),
      borderRadius: AppSpacing.radiusSm,
      duration: const Duration(seconds: 4),
      icon: const Icon(
        Icons.error,
        color: AppColors.textOnPrimary,
      ),
    );
  }

  /// Show warning snackbar
  static void showWarning(String message, {String? title}) {
    Get.snackbar(
      title ?? 'Warning',
      message,
      backgroundColor: AppColors.warning,
      colorText: AppColors.textOnSecondary,
      snackPosition: SnackPosition.TOP,
      margin: const EdgeInsets.all(AppSpacing.md),
      borderRadius: AppSpacing.radiusSm,
      duration: const Duration(seconds: 3),
      icon: const Icon(
        Icons.warning,
        color: AppColors.textOnSecondary,
      ),
    );
  }

  /// Show info snackbar
  static void showInfo(String message, {String? title}) {
    Get.snackbar(
      title ?? 'Info',
      message,
      backgroundColor: AppColors.info,
      colorText: AppColors.textOnPrimary,
      snackPosition: SnackPosition.TOP,
      margin: const EdgeInsets.all(AppSpacing.md),
      borderRadius: AppSpacing.radiusSm,
      duration: const Duration(seconds: 3),
      icon: const Icon(
        Icons.info,
        color: AppColors.textOnPrimary,
      ),
    );
  }

  /// Show custom snackbar
  static void show({
    required String message,
    String? title,
    Color? backgroundColor,
    Color? textColor,
    Duration? duration,
    Widget? icon,
    SnackPosition position = SnackPosition.TOP,
  }) {
    Get.snackbar(
      title ?? '',
      message,
      backgroundColor: backgroundColor ?? AppColors.darkSurface,
      colorText: textColor ?? AppColors.darkTextPrimary,
      snackPosition: position,
      margin: const EdgeInsets.all(AppSpacing.md),
      borderRadius: AppSpacing.radiusSm,
      duration: duration ?? const Duration(seconds: 3),
      icon: icon,
    );
  }
}
