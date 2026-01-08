import 'dart:async';

import '../error/exceptions.dart';
import '../error/failures.dart';
import '../result/result.dart';

/// Utility class for handling async operations safely.
class AsyncUtils {
  AsyncUtils._();

  /// Executes an async operation and wraps the result in a Result type.
  /// Catches exceptions and converts them to Failures.
  static Future<Result<T>> guardAsync<T>(Future<T> Function() operation) async {
    try {
      final result = await operation();
      return Success(result);
    } on ServerException catch (e) {
      return Error(ServerFailure(message: e.message, code: e.code));
    } on NetworkException catch (e) {
      return Error(NetworkFailure(message: e.message, code: e.code));
    } on CacheException catch (e) {
      return Error(CacheFailure(message: e.message, code: e.code));
    } on TimeoutException catch (e) {
      return Error(TimeoutFailure(message: e.message, code: e.code));
    } catch (e) {
      return Error(UnknownFailure(message: e.toString()));
    }
  }

  /// Executes an async operation with a timeout.
  static Future<Result<T>> guardAsyncWithTimeout<T>(
    Future<T> Function() operation, {
    Duration timeout = const Duration(seconds: 30),
  }) async {
    try {
      final result = await operation().timeout(timeout);
      return Success(result);
    } on TimeoutException catch (_) {
      return Error(
        const TimeoutFailure(message: 'Operation timed out', code: 'TIMEOUT'),
      );
    } on ServerException catch (e) {
      return Error(ServerFailure(message: e.message, code: e.code));
    } on NetworkException catch (e) {
      return Error(NetworkFailure(message: e.message, code: e.code));
    } catch (e) {
      return Error(UnknownFailure(message: e.toString()));
    }
  }

  /// Debounce function to limit the rate of function calls.
  static Timer? _debounceTimer;
  static void debounce(Duration duration, VoidCallback callback) {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(duration, callback);
  }

  /// Creates a delayed future.
  static Future<void> delay(Duration duration) async {
    await Future.delayed(duration);
  }
}

typedef VoidCallback = void Function();
