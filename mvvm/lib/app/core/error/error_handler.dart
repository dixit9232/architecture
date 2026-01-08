import 'package:get/get.dart';

import '../error/app_exception.dart';
import '../../shared/widgets/app_snackbar.dart';

/// Centralized error handler for the application
class ErrorHandler {
  ErrorHandler._();

  /// Handle an exception and show appropriate UI feedback
  static void handle(dynamic error, {bool showSnackbar = true}) {
    String message;
    
    if (error is AppException) {
      message = error.message;
      _logError(error.code ?? 'UNKNOWN', message);
    } else {
      message = 'An unexpected error occurred';
      _logError('UNEXPECTED', error.toString());
    }

    if (showSnackbar) {
      AppSnackbar.showError(message);
    }
  }

  /// Handle authentication errors (e.g., redirect to login)
  static void handleAuthError([String? message]) {
    AppSnackbar.showError(message ?? 'Session expired. Please login again.');
    
    // Navigate to login
    // Get.offAllNamed(AppRoutes.login);
  }

  /// Handle network errors
  static void handleNetworkError([String? message]) {
    AppSnackbar.showError(
      message ?? 'Network error. Please check your connection.',
    );
  }

  /// Handle validation errors
  static void handleValidationError(String message) {
    AppSnackbar.showWarning(message);
  }

  /// Log error for debugging/analytics
  static void _logError(String code, String message) {
    // In production, send to analytics/crash reporting
    if (Get.isLogEnable) {
      Get.log('[$code] $message');
    }
  }
}
