/// API state wrapper
/// Represents the state of an async operation
enum ApiStatus {
  initial,
  loading,
  success,
  error,
}

/// Generic API state class
/// Wraps data with loading/error states
class ApiState<T> {
  final ApiStatus status;
  final T? data;
  final String? errorMessage;

  const ApiState._({
    required this.status,
    this.data,
    this.errorMessage,
  });

  /// Initial state - no operation started
  factory ApiState.initial() => const ApiState._(status: ApiStatus.initial);

  /// Loading state - operation in progress
  factory ApiState.loading() => const ApiState._(status: ApiStatus.loading);

  /// Success state - operation completed with data
  factory ApiState.success(T data) => ApiState._(
        status: ApiStatus.success,
        data: data,
      );

  /// Error state - operation failed with message
  factory ApiState.error(String message) => ApiState._(
        status: ApiStatus.error,
        errorMessage: message,
      );

  /// Check if in initial state
  bool get isInitial => status == ApiStatus.initial;

  /// Check if loading
  bool get isLoading => status == ApiStatus.loading;

  /// Check if successful
  bool get isSuccess => status == ApiStatus.success;

  /// Check if error occurred
  bool get isError => status == ApiStatus.error;

  /// Copy with new values
  ApiState<T> copyWith({
    ApiStatus? status,
    T? data,
    String? errorMessage,
  }) {
    return ApiState._(
      status: status ?? this.status,
      data: data ?? this.data,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  String toString() =>
      'ApiState(status: $status, data: $data, errorMessage: $errorMessage)';
}
