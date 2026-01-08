/// Represents domain-level failures
/// Used to map exceptions to user-friendly error states
abstract class Failure {
  final String message;
  final String? code;

  const Failure({required this.message, this.code});
}

/// Network failure
class NetworkFailure extends Failure {
  const NetworkFailure({super.message = 'Network connection failed'});
}

/// Server failure
class ServerFailure extends Failure {
  const ServerFailure({super.message = 'Server error occurred'});
}

/// Authentication failure
class AuthFailure extends Failure {
  const AuthFailure({super.message = 'Authentication failed'});
}

/// Validation failure
class ValidationFailure extends Failure {
  final Map<String, String>? fieldErrors;

  const ValidationFailure({
    super.message = 'Validation failed',
    this.fieldErrors,
  });
}

/// Cache failure
class CacheFailure extends Failure {
  const CacheFailure({super.message = 'Cache operation failed'});
}

/// Unknown failure
class UnknownFailure extends Failure {
  const UnknownFailure({super.message = 'An unknown error occurred'});
}
