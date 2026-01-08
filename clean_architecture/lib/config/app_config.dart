/// Environment configuration.
enum Environment { development, staging, production }

/// App configuration based on environment.
class AppConfig {
  final Environment environment;
  final String appName;
  final String baseUrl;
  final bool enableLogging;
  final bool enableAnalytics;
  final Duration splashDuration;
  final Duration apiTimeout;

  const AppConfig({
    required this.environment,
    required this.appName,
    required this.baseUrl,
    required this.enableLogging,
    required this.enableAnalytics,
    required this.splashDuration,
    required this.apiTimeout,
  });

  /// Development configuration.
  factory AppConfig.development() {
    return const AppConfig(
      environment: Environment.development,
      appName: 'Clean Architecture (Dev)',
      baseUrl: 'https://dev-api.example.com',
      enableLogging: true,
      enableAnalytics: false,
      splashDuration: Duration(seconds: 3),
      apiTimeout: Duration(seconds: 30),
    );
  }

  /// Staging configuration.
  factory AppConfig.staging() {
    return const AppConfig(
      environment: Environment.staging,
      appName: 'Clean Architecture (Staging)',
      baseUrl: 'https://staging-api.example.com',
      enableLogging: true,
      enableAnalytics: true,
      splashDuration: Duration(seconds: 2),
      apiTimeout: Duration(seconds: 30),
    );
  }

  /// Production configuration.
  factory AppConfig.production() {
    return const AppConfig(
      environment: Environment.production,
      appName: 'Clean Architecture',
      baseUrl: 'https://api.example.com',
      enableLogging: false,
      enableAnalytics: true,
      splashDuration: Duration(seconds: 2),
      apiTimeout: Duration(seconds: 30),
    );
  }

  /// Returns true if running in development mode.
  bool get isDevelopment => environment == Environment.development;

  /// Returns true if running in staging mode.
  bool get isStaging => environment == Environment.staging;

  /// Returns true if running in production mode.
  bool get isProduction => environment == Environment.production;
}
