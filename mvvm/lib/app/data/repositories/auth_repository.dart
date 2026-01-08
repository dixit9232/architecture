import '../models/models.dart';
import '../sources/auth_dummy_source.dart';

/// Authentication repository
/// Abstracts data sources and provides clean API to ViewModels
class AuthRepository {
  final AuthDummySource _authSource;

  AuthRepository({AuthDummySource? authSource})
      : _authSource = authSource ?? AuthDummySource();

  /// Cached current user
  UserModel? _currentUser;
  UserModel? get currentUser => _currentUser;

  /// Cached auth response
  AuthResponseModel? _authResponse;
  String? get token => _authResponse?.token;
  bool get isAuthenticated => _authResponse != null && !_authResponse!.isExpired;

  /// Login user
  Future<AuthResponseModel> login({
    required String email,
    required String password,
  }) async {
    final request = AuthRequestModel(email: email, password: password);
    final response = await _authSource.login(request);
    
    _authResponse = response;
    _currentUser = response.user;
    
    return response;
  }

  /// Register new user
  Future<AuthResponseModel> signup({
    required String email,
    required String password,
    required String name,
  }) async {
    final request = SignupRequestModel(
      email: email,
      password: password,
      name: name,
    );
    final response = await _authSource.signup(request);
    
    _authResponse = response;
    _currentUser = response.user;
    
    return response;
  }

  /// Logout user
  Future<void> logout() async {
    await _authSource.logout();
    _currentUser = null;
    _authResponse = null;
  }

  /// Get session validity stream
  Stream<bool> getSessionStream() {
    return _authSource.sessionStream();
  }

  /// Clear cached data
  void clearCache() {
    _currentUser = null;
    _authResponse = null;
  }
}
