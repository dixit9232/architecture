import 'dart:async';

import 'package:get/get.dart';

import '../../../../core/usecases/usecase.dart';
import '../../../../routes/app_routes.dart';
import '../../domain/usecases/usecases.dart';
import '../state/splash_state.dart';

/// Controller for splash screen.
/// Manages splash screen state and navigation.
class SplashController extends GetxController {
  final InitializeAppUseCase _initializeAppUseCase;
  final GetSplashTimerUseCase _getSplashTimerUseCase;

  SplashController({
    required InitializeAppUseCase initializeAppUseCase,
    required GetSplashTimerUseCase getSplashTimerUseCase,
  }) : _initializeAppUseCase = initializeAppUseCase,
       _getSplashTimerUseCase = getSplashTimerUseCase;

  /// Observable state.
  final Rx<SplashState> state = SplashState.initial().obs;

  /// Stream subscription for timer.
  StreamSubscription<int>? _timerSubscription;

  /// Splash duration in seconds.
  static const int splashDuration = 3;

  @override
  void onInit() {
    super.onInit();
    _initializeSplash();
  }

  @override
  void onClose() {
    _timerSubscription?.cancel();
    super.onClose();
  }

  /// Initializes the splash screen.
  Future<void> _initializeSplash() async {
    state.value = SplashState.loading();

    // Start the timer stream
    _startTimer();

    // Initialize the app
    final result = await _initializeAppUseCase(const NoParams());

    result.when(
      success: (splashStatus) {
        state.value = SplashState.initialized(splashStatus);
      },
      error: (failure) {
        state.value = SplashState.error(failure.message);
      },
    );
  }

  /// Starts the splash timer.
  void _startTimer() {
    final timerStream = _getSplashTimerUseCase(
      const SplashTimerParams(durationSeconds: splashDuration),
    );

    _timerSubscription = timerStream.cast<int>().listen(
      (value) {
        state.value = state.value.copyWith(timerValue: value);

        // Navigate when timer reaches 0 and app is initialized
        if (value == 0 && state.value.status == SplashStateStatus.initialized) {
          _navigateToNextScreen();
        }
      },
      onError: (error) {
        // Handle timer error silently, continue with navigation
        _navigateToNextScreen();
      },
      onDone: () {
        // Ensure navigation happens when timer completes
        if (state.value.status == SplashStateStatus.initialized) {
          _navigateToNextScreen();
        }
      },
    );
  }

  /// Navigates to the appropriate screen based on auth status.
  void _navigateToNextScreen() {
    final splashStatus = state.value.splashStatus;

    if (splashStatus != null && splashStatus.isAuthenticated) {
      // Navigate to home if authenticated
      // For now, navigate to login since we don't have home
      Get.offAllNamed(AppRoutes.login);
    } else {
      // Navigate to login if not authenticated
      Get.offAllNamed(AppRoutes.login);
    }
  }

  /// Retries initialization on error.
  void retry() {
    _initializeSplash();
  }
}
