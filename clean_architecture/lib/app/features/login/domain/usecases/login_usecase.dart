import '../../../../core/result/result.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/login_credentials.dart';
import '../entities/user.dart';
import '../repositories/login_repository.dart';

/// Use case for user login.
/// Encapsulates login business logic.
class LoginUseCase implements AsyncUseCase<User, LoginCredentials> {
  final LoginRepository _repository;

  LoginUseCase(this._repository);

  @override
  Future<Result<User>> call(LoginCredentials params) async {
    return await _repository.login(params);
  }
}
