/// Base exception class for all app exceptions
class AppException implements Exception {
  final String message;
  final String? code;
  final dynamic originalError;

  const AppException({
    required this.message,
    this.code,
    this.originalError,
  });

  /// Factory constructors for common exception types
  factory AppException.network([String? message]) {
    return NetworkException(
      message: message ?? 'Network error occurred. Please check your connection.',
    );
  }

  factory AppException.server([String? message]) {
    return ServerException(
      message: message ?? 'Server error occurred. Please try again later.',
    );
  }

  factory AppException.authentication([String? message]) {
    return AuthenticationException(
      message: message ?? 'Authentication failed. Please login again.',
    );
  }

  factory AppException.validation(String message) {
    return ValidationException(message: message);
  }

  factory AppException.timeout([String? message]) {
    return TimeoutException(
      message: message ?? 'Request timed out. Please try again.',
    );
  }

  factory AppException.notFound([String? message]) {
    return NotFoundException(
      message: message ?? 'Requested resource not found.',
    );
  }

  factory AppException.unexpected([String? message]) {
    return UnexpectedException(
      message: message ?? 'An unexpected error occurred.',
    );
  }

  @override
  String toString() => 'AppException: $message (code: $code)';
}

/// Network-related exceptions
class NetworkException extends AppException {
  const NetworkException({required super.message, super.code = 'NETWORK_ERROR'});
}

/// Server-related exceptions
class ServerException extends AppException {
  const ServerException({required super.message, super.code = 'SERVER_ERROR'});
}

/// Authentication-related exceptions
class AuthenticationException extends AppException {
  const AuthenticationException({
    required super.message,
    super.code = 'AUTH_ERROR',
  });
}

/// Validation-related exceptions
class ValidationException extends AppException {
  const ValidationException({
    required super.message,
    super.code = 'VALIDATION_ERROR',
  });
}

/// Timeout exceptions
class TimeoutException extends AppException {
  const TimeoutException({
    required super.message,
    super.code = 'TIMEOUT_ERROR',
  });
}

/// Not found exceptions
class NotFoundException extends AppException {
  const NotFoundException({
    required super.message,
    super.code = 'NOT_FOUND',
  });
}

/// Unexpected/unknown exceptions
class UnexpectedException extends AppException {
  const UnexpectedException({
    required super.message,
    super.code = 'UNEXPECTED_ERROR',
  });
}
