import 'dart:async';
import 'package:get/get.dart';
import '../../../core/base/base_controller.dart';
import '../../../routes/app_routes.dart';
import '../../../../config/app_config.dart';

/// Splash screen controller
/// Handles initialization timer and navigation
class SplashController extends BaseController {
  /// Countdown seconds remaining
  final RxInt secondsRemaining = 0.obs;

  /// Stream controller for countdown
  StreamController<int>? _countdownController;

  @override
  void onInit() {
    super.onInit();
    _startSplashTimer();
  }

  /// Starts the splash timer using a stream
  void _startSplashTimer() {
    final duration = AppConfig.splashDuration;
    secondsRemaining.value = duration;

    // Create countdown stream
    _countdownController = StreamController<int>();

    // Create periodic stream for countdown
    final countdownStream = Stream.periodic(
      const Duration(seconds: 1),
      (count) => duration - count - 1,
    ).take(duration);

    // Subscribe to countdown stream
    final subscription = countdownStream.listen(
      (seconds) {
        secondsRemaining.value = seconds;
        _countdownController?.add(seconds);
      },
      onDone: () {
        _navigateToLogin();
      },
      onError: (error) {
        // Handle stream error - still navigate to login
        _navigateToLogin();
      },
    );

    // Add subscription for cleanup
    addSubscription(subscription);
  }

  /// Navigate to login screen
  void _navigateToLogin() {
    Get.offAllNamed(AppRoutes.login);
  }

  /// Skip splash and navigate immediately
  void skipSplash() {
    _navigateToLogin();
  }

  @override
  void onClose() {
    _countdownController?.close();
    super.onClose();
  }
}
