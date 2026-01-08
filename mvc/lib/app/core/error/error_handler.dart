import '../../../app/shared/strings/error_strings.dart';
import 'exceptions.dart';
import 'failures.dart';

/// Centralized error handler
/// Maps exceptions to user-friendly failures
class ErrorHandler {
  ErrorHandler._();

  /// Maps an exception to a failure
  static Failure handleException(dynamic exception) {
    if (exception is NetworkException) {
      return NetworkFailure(
        message: exception.message,
        code: exception.code,
      );
    }

    if (exception is ServerException) {
      return ServerFailure(
        message: exception.message,
        code: exception.code,
      );
    }

    if (exception is TimeoutException) {
      return TimeoutFailure(
        message: exception.message,
        code: exception.code,
      );
    }

    if (exception is AuthException) {
      return AuthFailure(
        message: exception.message,
        code: exception.code,
      );
    }

    if (exception is CacheException) {
      return CacheFailure(
        message: exception.message,
        code: exception.code,
      );
    }

    // Unknown exception
    return UnknownFailure(
      message: ErrorStrings.unknownError,
      code: 'UNKNOWN',
    );
  }

  /// Maps a failure to a user-friendly message
  static String getErrorMessage(Failure failure) {
    if (failure is NetworkFailure) {
      return ErrorStrings.networkError;
    }

    if (failure is TimeoutFailure) {
      return ErrorStrings.timeoutError;
    }

    if (failure is ServerFailure) {
      return ErrorStrings.serverError;
    }

    if (failure is AuthFailure) {
      return failure.message;
    }

    if (failure is ValidationFailure) {
      return failure.message;
    }

    return ErrorStrings.unknownError;
  }

  /// Logs error for debugging (placeholder for actual logging)
  static void logError(dynamic error, [StackTrace? stackTrace]) {
    // TODO: Implement actual logging (e.g., Firebase Crashlytics, Sentry)
    // For now, just print in debug mode
    assert(() {
      print('Error: $error');
      if (stackTrace != null) {
        print('StackTrace: $stackTrace');
      }
      return true;
    }());
  }
}
