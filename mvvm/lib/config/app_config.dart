/// Application-wide configuration settings
class AppConfig {
  AppConfig._();

  /// Application name
  static const String appName = 'MVVM Template';

  /// Application version
  static const String appVersion = '1.0.0';

  /// API base URL (for future real API integration)
  static const String apiBaseUrl = 'https://api.example.com';

  /// Splash screen duration in seconds
  static const int splashDuration = 3;

  /// Session timeout in minutes
  static const int sessionTimeout = 30;

  /// Enable debug mode
  static bool isDebugMode = true;

  /// Initialize app configurations
  static void initialize() {
    // Add any initialization logic here
    // This could include:
    // - Loading environment variables
    // - Setting up logging
    // - Initializing analytics
  }
}
