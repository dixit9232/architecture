import 'dart:async';
import '../models/auth_response_model.dart';
import '../models/user_model.dart';
import '../../core/error/exceptions.dart';

/// Auth provider - Dummy API implementation
/// Simulates HTTP calls with artificial delays
class AuthProvider {
  /// Simulated delay for API calls
  static const Duration _apiDelay = Duration(seconds: 2);

  /// Dummy user database
  static final Map<String, Map<String, dynamic>> _users = {
    'test@example.com': {
      'id': '1',
      'email': 'test@example.com',
      'password': 'password123',
      'name': 'Test User',
    },
  };

  /// Login with email and password
  /// Returns [AuthResponseModel] on success
  /// Throws [AuthException] on failure
  Future<AuthResponseModel> login({
    required String email,
    required String password,
  }) async {
    // Simulate network delay
    await Future.delayed(_apiDelay);

    // Simulate random network error (10% chance)
    if (_shouldSimulateError(0.1)) {
      throw const NetworkException(
        message: 'Network connection failed',
        code: 'NETWORK_ERROR',
      );
    }

    // Check credentials
    final userData = _users[email];
    if (userData == null || userData['password'] != password) {
      throw const AuthException(
        message: 'Invalid email or password',
        code: 'INVALID_CREDENTIALS',
      );
    }

    // Return success response
    return AuthResponseModel(
      success: true,
      token: 'dummy_token_${DateTime.now().millisecondsSinceEpoch}',
      refreshToken: 'dummy_refresh_token',
      user: UserModel(
        id: userData['id'] as String,
        email: userData['email'] as String,
        name: userData['name'] as String?,
        createdAt: DateTime.now(),
      ),
      expiresAt: DateTime.now().add(const Duration(hours: 24)),
    );
  }

  /// Sign up with email and password
  /// Returns [AuthResponseModel] on success
  /// Throws [AuthException] on failure
  Future<AuthResponseModel> signup({
    required String email,
    required String password,
    String? name,
  }) async {
    // Simulate network delay
    await Future.delayed(_apiDelay);

    // Simulate random network error (10% chance)
    if (_shouldSimulateError(0.1)) {
      throw const NetworkException(
        message: 'Network connection failed',
        code: 'NETWORK_ERROR',
      );
    }

    // Check if user already exists
    if (_users.containsKey(email)) {
      throw const AuthException(
        message: 'Email already registered',
        code: 'EMAIL_EXISTS',
      );
    }

    // Create new user
    final newUserId = 'user_${DateTime.now().millisecondsSinceEpoch}';
    _users[email] = {
      'id': newUserId,
      'email': email,
      'password': password,
      'name': name,
    };

    // Return success response
    return AuthResponseModel(
      success: true,
      token: 'dummy_token_$newUserId',
      refreshToken: 'dummy_refresh_token',
      user: UserModel(
        id: newUserId,
        email: email,
        name: name,
        createdAt: DateTime.now(),
      ),
      message: 'Account created successfully',
      expiresAt: DateTime.now().add(const Duration(hours: 24)),
    );
  }

  /// Logout
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 500));
  }

  /// Stream-based session check
  /// Emits session status periodically
  Stream<bool> sessionStatusStream({
    Duration checkInterval = const Duration(seconds: 30),
  }) async* {
    while (true) {
      await Future.delayed(checkInterval);
      // Simulate session check - always valid in this dummy
      yield true;
    }
  }

  /// Helper to simulate random errors
  bool _shouldSimulateError(double probability) {
    return DateTime.now().millisecond / 1000 < probability;
  }
}
