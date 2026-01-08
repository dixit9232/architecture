import '../../domain/entities/splash_status.dart';

/// Enum representing splash screen states.
enum SplashStateStatus { initial, loading, initialized, error }

/// State class for splash screen.
/// Immutable and used by the controller to manage UI state.
class SplashState {
  final SplashStateStatus status;
  final SplashStatus? splashStatus;
  final int timerValue;
  final String? errorMessage;

  const SplashState({
    this.status = SplashStateStatus.initial,
    this.splashStatus,
    this.timerValue = 0,
    this.errorMessage,
  });

  /// Creates initial state.
  factory SplashState.initial() => const SplashState();

  /// Creates loading state.
  factory SplashState.loading() =>
      const SplashState(status: SplashStateStatus.loading);

  /// Creates initialized state.
  factory SplashState.initialized(SplashStatus splashStatus) => SplashState(
    status: SplashStateStatus.initialized,
    splashStatus: splashStatus,
  );

  /// Creates error state.
  factory SplashState.error(String message) =>
      SplashState(status: SplashStateStatus.error, errorMessage: message);

  /// Creates a copy with updated values.
  SplashState copyWith({
    SplashStateStatus? status,
    SplashStatus? splashStatus,
    int? timerValue,
    String? errorMessage,
  }) {
    return SplashState(
      status: status ?? this.status,
      splashStatus: splashStatus ?? this.splashStatus,
      timerValue: timerValue ?? this.timerValue,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  String toString() =>
      'SplashState(status: $status, timerValue: $timerValue, errorMessage: $errorMessage)';
}
