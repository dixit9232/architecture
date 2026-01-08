/// Error-related strings
class ErrorStrings {
  ErrorStrings._();

  // General errors
  static const String somethingWentWrong = 'Something went wrong';
  static const String unexpectedError = 'An unexpected error occurred';
  static const String tryAgain = 'Please try again';

  // Network errors
  static const String noInternet = 'No internet connection';
  static const String connectionTimeout = 'Connection timed out';
  static const String serverError = 'Server error. Please try again later.';
  static const String networkError = 'Network error. Please check your connection.';

  // Authentication errors
  static const String invalidCredentials = 'Invalid email or password';
  static const String sessionExpired = 'Your session has expired. Please login again.';
  static const String unauthorized = 'You are not authorized to perform this action';
  static const String userNotFound = 'User not found';
  static const String emailAlreadyExists = 'Email already registered';

  // Validation errors
  static const String requiredField = 'This field is required';
  static const String invalidEmail = 'Please enter a valid email address';
  static const String passwordTooShort = 'Password must be at least 8 characters';
  static const String passwordsDoNotMatch = 'Passwords do not match';
  static const String invalidInput = 'Invalid input';

  // Not found
  static const String pageNotFound = 'Page not found';
  static const String resourceNotFound = 'Requested resource not found';
}
