import '../result/result.dart';

/// Base use case interface for synchronous operations.
/// [Type] is the return type of the use case.
/// [Params] is the input parameters type.
abstract class UseCase<Type, Params> {
  Result<Type> call(Params params);
}

/// Base use case interface for asynchronous operations.
/// [Type] is the return type of the use case.
/// [Params] is the input parameters type.
abstract class AsyncUseCase<Type, Params> {
  Future<Result<Type>> call(Params params);
}

/// Base use case interface for stream-based operations.
/// [Type] is the stream data type.
/// [Params] is the input parameters type.
abstract class StreamUseCase<Type, Params> {
  Stream<Result<Type>> call(Params params);
}

/// Parameter class for use cases that don't require any parameters.
class NoParams {
  const NoParams();
}
