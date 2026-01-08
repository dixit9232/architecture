import '../models/auth_response_model.dart';
import '../providers/auth_provider.dart';

/// Auth repository
/// Acts as single source of truth for authentication
/// Abstracts providers from controllers
abstract class AuthRepository {
  Future<AuthResponseModel> login({
    required String email,
    required String password,
  });

  Future<AuthResponseModel> signup({
    required String email,
    required String password,
    String? name,
  });

  Future<void> logout();

  Stream<bool> sessionStatusStream();
}

/// Auth repository implementation
class AuthRepositoryImpl implements AuthRepository {
  final AuthProvider _authProvider;

  AuthRepositoryImpl({AuthProvider? authProvider})
      : _authProvider = authProvider ?? AuthProvider();

  @override
  Future<AuthResponseModel> login({
    required String email,
    required String password,
  }) {
    return _authProvider.login(email: email, password: password);
  }

  @override
  Future<AuthResponseModel> signup({
    required String email,
    required String password,
    String? name,
  }) {
    return _authProvider.signup(
      email: email,
      password: password,
      name: name,
    );
  }

  @override
  Future<void> logout() {
    return _authProvider.logout();
  }

  @override
  Stream<bool> sessionStatusStream() {
    return _authProvider.sessionStatusStream();
  }
}
