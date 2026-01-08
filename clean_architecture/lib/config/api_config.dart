/// API configuration and endpoints.
class ApiConfig {
  ApiConfig._();

  // Base URLs for different environments
  static const String devBaseUrl = 'https://dev-api.example.com';
  static const String stagingBaseUrl = 'https://staging-api.example.com';
  static const String prodBaseUrl = 'https://api.example.com';

  // API Version
  static const String apiVersion = 'v1';

  // Timeouts
  static const Duration connectionTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 30);

  // Retry configuration
  static const int maxRetries = 3;
  static const Duration retryDelay = Duration(seconds: 1);

  // Endpoints
  static const String authLogin = '/auth/login';
  static const String authSignup = '/auth/signup';
  static const String authLogout = '/auth/logout';
  static const String authRefresh = '/auth/refresh';
  static const String authForgotPassword = '/auth/forgot-password';
  static const String authResetPassword = '/auth/reset-password';

  static const String userProfile = '/user/profile';
  static const String userUpdate = '/user/update';

  /// Builds full endpoint URL.
  static String endpoint(String baseUrl, String path) {
    return '$baseUrl/api/$apiVersion$path';
  }
}
