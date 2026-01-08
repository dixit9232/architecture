import '../../../../core/result/result.dart';
import '../entities/login_credentials.dart';
import '../entities/user.dart';

/// Abstract repository defining login-related operations contract.
/// Implemented in data layer.
abstract class LoginRepository {
  /// Authenticates user with credentials.
  Future<Result<User>> login(LoginCredentials credentials);

  /// Logs out the current user.
  Future<Result<void>> logout();

  /// Gets the currently logged in user.
  Future<Result<User?>> getCurrentUser();
}
