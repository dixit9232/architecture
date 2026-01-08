import '../../../../core/result/result.dart';
import '../../../login/domain/entities/user.dart';
import '../entities/signup_credentials.dart';

/// Abstract repository defining signup-related operations contract.
/// Implemented in data layer.
abstract class SignupRepository {
  /// Registers a new user with credentials.
  Future<Result<User>> signup(SignupCredentials credentials);

  /// Checks if email is already registered.
  Future<Result<bool>> isEmailAvailable(String email);
}
