import '../../../../core/result/result.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/signup_repository.dart';

/// Use case for checking email availability.
class CheckEmailAvailabilityUseCase implements AsyncUseCase<bool, String> {
  final SignupRepository _repository;

  CheckEmailAvailabilityUseCase(this._repository);

  @override
  Future<Result<bool>> call(String email) async {
    return await _repository.isEmailAvailable(email);
  }
}
