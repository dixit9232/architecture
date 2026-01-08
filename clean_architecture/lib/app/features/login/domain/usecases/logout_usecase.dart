import '../../../../core/result/result.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/login_repository.dart';

/// Use case for user logout.
class LogoutUseCase implements AsyncUseCase<void, NoParams> {
  final LoginRepository _repository;

  LogoutUseCase(this._repository);

  @override
  Future<Result<void>> call(NoParams params) async {
    return await _repository.logout();
  }
}
