/// Splash domain entity representing initialization status.
class SplashStatus {
  final bool isInitialized;
  final bool isAuthenticated;
  final String? errorMessage;

  const SplashStatus({
    required this.isInitialized,
    required this.isAuthenticated,
    this.errorMessage,
  });

  /// Creates an initial uninitialized status.
  factory SplashStatus.initial() =>
      const SplashStatus(isInitialized: false, isAuthenticated: false);

  /// Creates a successfully initialized status.
  factory SplashStatus.initialized({required bool isAuthenticated}) =>
      SplashStatus(isInitialized: true, isAuthenticated: isAuthenticated);

  /// Creates an error status.
  factory SplashStatus.error(String message) => SplashStatus(
    isInitialized: false,
    isAuthenticated: false,
    errorMessage: message,
  );

  @override
  String toString() =>
      'SplashStatus(isInitialized: $isInitialized, isAuthenticated: $isAuthenticated, errorMessage: $errorMessage)';
}
