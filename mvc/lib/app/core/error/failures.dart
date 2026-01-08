/// Application failure types
/// Represents different types of failures that can occur in the app
abstract class Failure {
  final String message;
  final String? code;

  const Failure({required this.message, this.code});

  @override
  String toString() => 'Failure(message: $message, code: $code)';
}

/// Network-related failures
class NetworkFailure extends Failure {
  const NetworkFailure({required super.message, super.code});
}

/// Server-related failures
class ServerFailure extends Failure {
  const ServerFailure({required super.message, super.code});
}

/// Timeout failures
class TimeoutFailure extends Failure {
  const TimeoutFailure({required super.message, super.code});
}

/// Authentication failures
class AuthFailure extends Failure {
  const AuthFailure({required super.message, super.code});
}

/// Validation failures
class ValidationFailure extends Failure {
  const ValidationFailure({required super.message, super.code});
}

/// Cache/Storage failures
class CacheFailure extends Failure {
  const CacheFailure({required super.message, super.code});
}

/// Unknown/Unexpected failures
class UnknownFailure extends Failure {
  const UnknownFailure({required super.message, super.code});
}
