/// API-related constants and configurations.
class ApiConstants {
  ApiConstants._();

  /// Base URL for API requests (placeholder)
  static const String baseUrl = 'https://api.example.com';

  /// API version
  static const String apiVersion = 'v1';

  /// Default timeout duration for API calls
  static const Duration defaultTimeout = Duration(seconds: 30);

  /// Connection timeout duration
  static const Duration connectionTimeout = Duration(seconds: 15);

  /// Receive timeout duration
  static const Duration receiveTimeout = Duration(seconds: 30);

  // API Endpoints (placeholders)
  static const String loginEndpoint = '/auth/login';
  static const String signupEndpoint = '/auth/signup';
  static const String refreshTokenEndpoint = '/auth/refresh';
  static const String logoutEndpoint = '/auth/logout';

  // HTTP Headers
  static const String contentTypeHeader = 'Content-Type';
  static const String authorizationHeader = 'Authorization';
  static const String acceptHeader = 'Accept';

  // Content Types
  static const String jsonContentType = 'application/json';

  // HTTP Status Codes
  static const int statusOk = 200;
  static const int statusCreated = 201;
  static const int statusBadRequest = 400;
  static const int statusUnauthorized = 401;
  static const int statusForbidden = 403;
  static const int statusNotFound = 404;
  static const int statusInternalServerError = 500;
}
