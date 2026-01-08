import '../../../../core/result/result.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../login/domain/entities/user.dart';
import '../entities/signup_credentials.dart';
import '../repositories/signup_repository.dart';

/// Use case for user signup.
/// Encapsulates signup business logic.
class SignupUseCase implements AsyncUseCase<User, SignupCredentials> {
  final SignupRepository _repository;

  SignupUseCase(this._repository);

  @override
  Future<Result<User>> call(SignupCredentials params) async {
    return await _repository.signup(params);
  }
}
