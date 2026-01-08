import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../strings/app_strings.dart';

/// Dialog utility for showing dialogs
class DialogUtils {
  DialogUtils._();

  /// Show confirmation dialog
  static Future<bool?> showConfirmDialog({
    required String title,
    required String message,
    String? confirmText,
    String? cancelText,
  }) async {
    return Get.dialog<bool>(
      AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: Text(cancelText ?? AppStrings.cancel),
          ),
          ElevatedButton(
            onPressed: () => Get.back(result: true),
            child: Text(confirmText ?? AppStrings.confirm),
          ),
        ],
      ),
    );
  }

  /// Show alert dialog
  static Future<void> showAlertDialog({
    required String title,
    required String message,
    String? buttonText,
  }) async {
    return Get.dialog(
      AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          ElevatedButton(
            onPressed: () => Get.back(),
            child: Text(buttonText ?? AppStrings.ok),
          ),
        ],
      ),
    );
  }

  /// Show loading dialog
  static void showLoading({String? message}) {
    Get.dialog(
      WillPopScope(
        onWillPop: () async => false,
        child: AlertDialog(
          content: Row(
            children: [
              const CircularProgressIndicator(),
              const SizedBox(width: 20),
              Text(message ?? AppStrings.loading),
            ],
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }

  /// Hide loading dialog
  static void hideLoading() {
    if (Get.isDialogOpen ?? false) {
      Get.back();
    }
  }
}
