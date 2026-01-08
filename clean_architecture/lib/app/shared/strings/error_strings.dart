/// Error-related strings for displaying error messages to users.
class ErrorStrings {
  ErrorStrings._();

  // General Errors
  static const String unknownError = 'An unknown error occurred';
  static const String somethingWentWrong = 'Something went wrong';
  static const String pleaseTryAgain = 'Please try again';
  static const String operationFailed = 'Operation failed';

  // Network Errors
  static const String noInternetConnection = 'No internet connection';
  static const String connectionTimeout = 'Connection timed out';
  static const String serverUnreachable = 'Server is unreachable';
  static const String networkError = 'Network error occurred';
  static const String checkYourConnection =
      'Please check your internet connection';

  // Server Errors
  static const String serverError = 'Server error occurred';
  static const String serviceUnavailable = 'Service temporarily unavailable';
  static const String internalServerError = 'Internal server error';
  static const String badRequest = 'Bad request';
  static const String notFound = 'Resource not found';

  // Authentication Errors
  static const String invalidCredentials = 'Invalid email or password';
  static const String sessionExpired = 'Your session has expired';
  static const String unauthorized = 'Unauthorized access';
  static const String accountDisabled = 'Account has been disabled';
  static const String emailAlreadyExists = 'Email already exists';
  static const String usernameAlreadyExists = 'Username already exists';
  static const String weakPassword = 'Password is too weak';
  static const String invalidEmail = 'Invalid email address';

  // Validation Errors
  static const String requiredField = 'This field is required';
  static const String invalidFormat = 'Invalid format';
  static const String passwordMismatch = 'Passwords do not match';
  static const String minLengthError = 'Minimum length not met';
  static const String maxLengthError = 'Maximum length exceeded';

  // Cache Errors
  static const String cacheError = 'Failed to load cached data';
  static const String cacheExpired = 'Cached data has expired';

  // Timeout Errors
  static const String requestTimeout = 'Request timed out';
  static const String operationTimeout = 'Operation timed out';
}
