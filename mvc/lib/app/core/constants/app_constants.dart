/// Application-level constants (non-UI)
class AppConstants {
  AppConstants._();

  /// Stream timeout duration
  static const Duration streamTimeout = Duration(seconds: 30);

  /// Default page size for pagination
  static const int defaultPageSize = 20;

  /// Debounce duration for search
  static const Duration debounceDuration = Duration(milliseconds: 500);

  /// Minimum password length
  static const int minPasswordLength = 8;

  /// Maximum retry attempts for API calls
  static const int maxRetryAttempts = 3;

  /// Animation durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 400);
  static const Duration longAnimation = Duration(milliseconds: 600);
}
