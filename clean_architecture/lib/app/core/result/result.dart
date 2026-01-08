import '../error/failures.dart';

/// A Result type that represents either a success or a failure.
/// This is a simplified Either type for handling outcomes without exceptions.
sealed class Result<T> {
  const Result();

  /// Returns true if this is a Success
  bool get isSuccess => this is Success<T>;

  /// Returns true if this is a Failure
  bool get isFailure => this is Failure;

  /// Gets the success value or null if this is a Failure
  T? get successOrNull {
    if (this is Success<T>) {
      return (this as Success<T>).data;
    }
    return null;
  }

  /// Gets the failure or null if this is a Success
  Failure? get failureOrNull {
    if (this is Error<T>) {
      return (this as Error<T>).failure;
    }
    return null;
  }

  /// Pattern matching on Result
  R when<R>({
    required R Function(T data) success,
    required R Function(Failure failure) error,
  }) {
    if (this is Success<T>) {
      return success((this as Success<T>).data);
    } else {
      return error((this as Error<T>).failure);
    }
  }

  /// Maps the success value to a new type
  Result<R> map<R>(R Function(T data) mapper) {
    if (this is Success<T>) {
      return Success(mapper((this as Success<T>).data));
    } else {
      return Error((this as Error<T>).failure);
    }
  }

  /// FlatMaps the success value to a new Result
  Result<R> flatMap<R>(Result<R> Function(T data) mapper) {
    if (this is Success<T>) {
      return mapper((this as Success<T>).data);
    } else {
      return Error((this as Error<T>).failure);
    }
  }
}

/// Success case of Result
final class Success<T> extends Result<T> {
  final T data;

  const Success(this.data);

  @override
  String toString() => 'Success(data: $data)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Success<T> && other.data == data;
  }

  @override
  int get hashCode => data.hashCode;
}

/// Error case of Result
final class Error<T> extends Result<T> {
  final Failure failure;

  const Error(this.failure);

  @override
  String toString() => 'Error(failure: $failure)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Error<T> && other.failure == failure;
  }

  @override
  int get hashCode => failure.hashCode;
}
