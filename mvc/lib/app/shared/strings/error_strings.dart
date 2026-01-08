/// Error-related strings
class ErrorStrings {
  ErrorStrings._();

  // Network errors
  static const String networkError = 'No internet connection. Please check your network.';
  static const String connectionFailed = 'Connection failed. Please try again.';

  // Server errors
  static const String serverError = 'Something went wrong. Please try again later.';
  static const String serviceUnavailable = 'Service is temporarily unavailable.';

  // Timeout errors
  static const String timeoutError = 'Request timed out. Please try again.';
  static const String connectionTimeout = 'Connection timed out.';

  // Auth errors
  static const String invalidCredentials = 'Invalid email or password.';
  static const String sessionExpired = 'Your session has expired. Please login again.';
  static const String unauthorized = 'You are not authorized to perform this action.';

  // Validation errors
  static const String validationFailed = 'Please check your input and try again.';
  static const String invalidInput = 'Invalid input provided.';

  // Generic errors
  static const String unknownError = 'An unexpected error occurred.';
  static const String somethingWentWrong = 'Something went wrong.';
  static const String tryAgain = 'Please try again.';

  // Not found
  static const String pageNotFound = 'Page not found';
  static const String resourceNotFound = 'The requested resource was not found.';
}
