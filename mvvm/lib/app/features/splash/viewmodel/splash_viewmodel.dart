import 'dart:async';

import 'package:get/get.dart';

import '../../../core/base/base_viewmodel.dart';
import '../../../core/utils/stream_manager.dart';
import '../../../routes/app_routes.dart';
import '../../../../config/app_config.dart';

/// Splash screen ViewModel
/// Handles splash timer and initial navigation
class SplashViewModel extends BaseViewModel {
  /// Countdown observable
  final RxInt countdown = 0.obs;

  /// Timer subscription
  StreamSubscription<int>? _timerSubscription;

  @override
  void onInit() {
    super.onInit();
    _startSplashTimer();
  }

  /// Start the splash countdown timer
  void _startSplashTimer() {
    final duration = AppConfig.splashDuration;
    countdown.value = duration;

    // Create countdown stream
    final stream = StreamManager.countdown(duration);

    _timerSubscription = subscribeToStream<int>(
      stream: stream,
      onData: (remaining) {
        countdown.value = remaining;
      },
      onDone: _onSplashComplete,
      timeout: Duration(seconds: duration + 5), // Safety timeout
    );
  }

  /// Called when splash timer completes
  void _onSplashComplete() {
    // Navigate to login (or check if user is logged in first)
    _navigateToLogin();
  }

  /// Navigate to login screen
  void _navigateToLogin() {
    Get.offAllNamed(AppRoutes.login);
  }

  /// Skip splash and navigate immediately
  void skipSplash() {
    _timerSubscription?.cancel();
    _navigateToLogin();
  }

  @override
  void onClose() {
    _timerSubscription?.cancel();
    super.onClose();
  }
}
