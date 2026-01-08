import '../error/app_exception.dart';

/// Represents the state of an API call
/// Uses sealed class pattern for exhaustive handling
sealed class ApiState<T> {
  const ApiState();

  /// Initial idle state
  factory ApiState.idle() = IdleState<T>;

  /// Loading state
  factory ApiState.loading() = LoadingState<T>;

  /// Success state with data
  factory ApiState.success(T data) = SuccessState<T>;

  /// Error state with exception
  factory ApiState.error(AppException exception) = ErrorState<T>;

  /// Helper getters for state checking
  bool get isIdle => this is IdleState<T>;
  bool get isLoading => this is LoadingState<T>;
  bool get isSuccess => this is SuccessState<T>;
  bool get isError => this is ErrorState<T>;

  /// Get data if in success state
  T? get data => this is SuccessState<T> ? (this as SuccessState<T>).data : null;

  /// Get exception if in error state
  AppException? get exception =>
      this is ErrorState<T> ? (this as ErrorState<T>).exception : null;

  /// Pattern matching helper
  R when<R>({
    required R Function() idle,
    required R Function() loading,
    required R Function(T data) success,
    required R Function(AppException exception) error,
  }) {
    return switch (this) {
      IdleState<T>() => idle(),
      LoadingState<T>() => loading(),
      SuccessState<T>(data: final data) => success(data),
      ErrorState<T>(exception: final exception) => error(exception),
    };
  }

  /// Pattern matching with default
  R maybeWhen<R>({
    R Function()? idle,
    R Function()? loading,
    R Function(T data)? success,
    R Function(AppException exception)? error,
    required R Function() orElse,
  }) {
    return switch (this) {
      IdleState<T>() => idle?.call() ?? orElse(),
      LoadingState<T>() => loading?.call() ?? orElse(),
      SuccessState<T>(data: final data) => success?.call(data) ?? orElse(),
      ErrorState<T>(exception: final exception) =>
        error?.call(exception) ?? orElse(),
    };
  }
}

/// Idle state - initial state before any operation
class IdleState<T> extends ApiState<T> {
  const IdleState();
}

/// Loading state - operation in progress
class LoadingState<T> extends ApiState<T> {
  const LoadingState();
}

/// Success state - operation completed successfully
class SuccessState<T> extends ApiState<T> {
  @override
  final T data;

  const SuccessState(this.data);
}

/// Error state - operation failed
class ErrorState<T> extends ApiState<T> {
  @override
  final AppException exception;

  const ErrorState(this.exception);
}
