import '../repositories/splash_repository.dart';

/// Parameters for the splash timer use case.
class SplashTimerParams {
  final int durationSeconds;

  const SplashTimerParams({required this.durationSeconds});
}

/// Use case for managing splash screen timer.
/// Returns a countdown stream.
class GetSplashTimerUseCase {
  final SplashRepository _repository;

  GetSplashTimerUseCase(this._repository);

  /// Executes the use case and returns a stream of countdown values.
  Stream<int> call(SplashTimerParams params) {
    return _repository.getSplashTimerStream(
      durationSeconds: params.durationSeconds,
    );
  }
}
