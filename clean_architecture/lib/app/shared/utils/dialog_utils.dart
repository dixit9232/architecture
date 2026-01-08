import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Dialog utility for displaying dialogs.
class DialogUtils {
  DialogUtils._();

  /// Shows a simple confirmation dialog.
  static Future<bool> showConfirmation({
    required String title,
    required String message,
    String confirmText = 'Confirm',
    String cancelText = 'Cancel',
  }) async {
    final result = await Get.dialog<bool>(
      AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: Text(cancelText),
          ),
          TextButton(
            onPressed: () => Get.back(result: true),
            child: Text(confirmText),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  /// Shows a simple alert dialog.
  static Future<void> showAlert({
    required String title,
    required String message,
    String buttonText = 'OK',
  }) async {
    await Get.dialog(
      AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(onPressed: () => Get.back(), child: Text(buttonText)),
        ],
      ),
    );
  }

  /// Shows a loading dialog.
  static void showLoading({String? message}) {
    Get.dialog(
      PopScope(
        canPop: false,
        child: AlertDialog(
          content: Row(
            children: [
              const CircularProgressIndicator(),
              const SizedBox(width: 16),
              Text(message ?? 'Loading...'),
            ],
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }

  /// Hides the loading dialog.
  static void hideLoading() {
    if (Get.isDialogOpen ?? false) {
      Get.back();
    }
  }
}
