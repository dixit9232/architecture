/// API configuration for dummy and real API settings
class ApiConfig {
  ApiConfig._();

  /// Simulated network delay in milliseconds
  static const int simulatedDelayMs = 1500;

  /// API timeout in seconds
  static const int timeoutSeconds = 30;

  /// Enable mock responses
  static const bool useMockData = true;

  /// API endpoints (for future real API integration)
  static const String loginEndpoint = '/auth/login';
  static const String signupEndpoint = '/auth/signup';
  static const String userEndpoint = '/user';
}
