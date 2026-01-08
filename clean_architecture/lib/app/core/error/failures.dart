/// Base failure class for domain layer error handling.
/// All specific failures extend this abstract class.
abstract class Failure {
  final String message;
  final String? code;

  const Failure({required this.message, this.code});

  @override
  String toString() => 'Failure(message: $message, code: $code)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Failure && other.message == message && other.code == code;
  }

  @override
  int get hashCode => message.hashCode ^ code.hashCode;
}

/// Server-side failures (API errors, server unavailable, etc.)
class ServerFailure extends Failure {
  const ServerFailure({required super.message, super.code});
}

/// Network failures (no internet, timeout, etc.)
class NetworkFailure extends Failure {
  const NetworkFailure({required super.message, super.code});
}

/// Cache/local storage failures
class CacheFailure extends Failure {
  const CacheFailure({required super.message, super.code});
}

/// Validation failures (input validation errors)
class ValidationFailure extends Failure {
  final Map<String, String>? fieldErrors;

  const ValidationFailure({
    required super.message,
    super.code,
    this.fieldErrors,
  });
}

/// Authentication failures (invalid credentials, expired session, etc.)
class AuthFailure extends Failure {
  const AuthFailure({required super.message, super.code});
}

/// Timeout failures
class TimeoutFailure extends Failure {
  const TimeoutFailure({required super.message, super.code});
}

/// Unknown/unexpected failures
class UnknownFailure extends Failure {
  const UnknownFailure({required super.message, super.code});
}
