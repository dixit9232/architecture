import '../../../../core/result/result.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/splash_status.dart';
import '../repositories/splash_repository.dart';

/// Use case for initializing the application.
/// Encapsulates the business logic for app initialization.
class InitializeAppUseCase implements AsyncUseCase<SplashStatus, NoParams> {
  final SplashRepository _repository;

  InitializeAppUseCase(this._repository);

  @override
  Future<Result<SplashStatus>> call(NoParams params) async {
    return await _repository.initializeApp();
  }
}
