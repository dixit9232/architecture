/// Application configuration settings
/// Contains environment-specific configurations and app-level flags
class AppConfig {
  AppConfig._();

  /// Current environment
  static const Environment environment = Environment.development;

  /// API base URL (dummy for template)
  static String get baseUrl {
    switch (environment) {
      case Environment.development:
        return 'https://api.dev.example.com';
      case Environment.staging:
        return 'https://api.staging.example.com';
      case Environment.production:
        return 'https://api.example.com';
    }
  }

  /// API timeout duration in seconds
  static const int apiTimeout = 30;

  /// Enable debug logging
  static bool get enableLogging => environment != Environment.production;

  /// App version
  static const String appVersion = '1.0.0';

  /// Build number
  static const int buildNumber = 1;

  /// Splash screen duration in seconds
  static const int splashDuration = 3;

  /// Session timeout duration in minutes (for auto-logout)
  static const int sessionTimeout = 30;
}

/// Application environment types
enum Environment {
  development,
  staging,
  production,
}
