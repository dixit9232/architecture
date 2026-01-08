import '../../../../core/error/exceptions.dart';
import '../models/login_request_model.dart';
import '../models/login_response_model.dart';
import '../models/user_model.dart';

/// Abstract data source for login operations.
abstract class LoginDataSource {
  /// Authenticates user with email and password.
  Future<LoginResponseModel> login(LoginRequestModel request);

  /// Logs out the current user.
  Future<void> logout();

  /// Gets the currently logged in user.
  Future<UserModel?> getCurrentUser();
}

/// Dummy implementation of login data source for development.
class DummyLoginDataSource implements LoginDataSource {
  // Simulated user storage
  UserModel? _currentUser;
  String? _accessToken;

  // Dummy credentials for testing
  static const _dummyEmail = 'test@example.com';
  static const _dummyPassword = 'password123';

  @override
  Future<LoginResponseModel> login(LoginRequestModel request) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    // Validate credentials
    if (request.email.isEmpty || request.password.isEmpty) {
      throw const ServerException(
        message: 'Email and password are required',
        code: 'VALIDATION_ERROR',
        statusCode: 400,
      );
    }

    // Simulate authentication
    if (request.email == _dummyEmail && request.password == _dummyPassword) {
      final user = UserModel(
        id: 'user_001',
        email: request.email,
        name: 'Test User',
        createdAt: DateTime.now(),
      );

      _currentUser = user;
      _accessToken =
          'dummy_access_token_${DateTime.now().millisecondsSinceEpoch}';

      return LoginResponseModel(
        user: user,
        accessToken: _accessToken!,
        refreshToken: 'dummy_refresh_token',
      );
    }

    // Simulate invalid credentials error
    throw const ServerException(
      message: 'Invalid email or password',
      code: 'INVALID_CREDENTIALS',
      statusCode: 401,
    );
  }

  @override
  Future<void> logout() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));

    _currentUser = null;
    _accessToken = null;
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    // Simulate cache/storage lookup
    await Future.delayed(const Duration(milliseconds: 200));
    return _currentUser;
  }
}
