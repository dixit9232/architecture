import 'dart:async';

import '../../../config/api_config.dart';
import '../../core/error/app_exception.dart';
import '../models/models.dart';

/// Dummy authentication data source
/// Simulates backend behavior with artificial delays
class AuthDummySource {
  /// Simulated user database
  final Map<String, Map<String, dynamic>> _users = {
    'test@example.com': {
      'id': 'user_001',
      'email': 'test@example.com',
      'password': 'password123',
      'name': 'Test User',
      'avatar': null,
      'created_at': '2024-01-01T00:00:00Z',
    },
  };

  /// Login with email and password
  Future<AuthResponseModel> login(AuthRequestModel request) async {
    // Simulate network delay
    await Future.delayed(
      Duration(milliseconds: ApiConfig.simulatedDelayMs),
    );

    // Check if user exists
    final userData = _users[request.email.toLowerCase()];
    if (userData == null) {
      throw AppException.authentication('User not found');
    }

    // Validate password
    if (userData['password'] != request.password) {
      throw AppException.authentication('Invalid password');
    }

    // Generate dummy response
    return AuthResponseModel(
      token: 'dummy_token_${DateTime.now().millisecondsSinceEpoch}',
      refreshToken: 'dummy_refresh_${DateTime.now().millisecondsSinceEpoch}',
      user: UserModel.fromJson(userData),
      expiresAt: DateTime.now().add(const Duration(hours: 24)),
    );
  }

  /// Register a new user
  Future<AuthResponseModel> signup(SignupRequestModel request) async {
    // Simulate network delay
    await Future.delayed(
      Duration(milliseconds: ApiConfig.simulatedDelayMs),
    );

    // Check if email already exists
    if (_users.containsKey(request.email.toLowerCase())) {
      throw AppException.validation('Email already registered');
    }

    // Create new user
    final userId = 'user_${DateTime.now().millisecondsSinceEpoch}';
    final userData = {
      'id': userId,
      'email': request.email.toLowerCase(),
      'password': request.password,
      'name': request.name,
      'avatar': null,
      'created_at': DateTime.now().toIso8601String(),
    };

    // Add to database
    _users[request.email.toLowerCase()] = userData;

    // Generate dummy response
    return AuthResponseModel(
      token: 'dummy_token_${DateTime.now().millisecondsSinceEpoch}',
      refreshToken: 'dummy_refresh_${DateTime.now().millisecondsSinceEpoch}',
      user: UserModel.fromJson(userData),
      expiresAt: DateTime.now().add(const Duration(hours: 24)),
    );
  }

  /// Logout (clear session)
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 500));
    // In a real app, invalidate token on server
  }

  /// Simulate session check as a stream
  Stream<bool> sessionStream() {
    return Stream.periodic(
      const Duration(seconds: 30),
      (count) => true, // Session is valid
    );
  }

  /// Simulate a network error
  Future<void> simulateNetworkError() async {
    await Future.delayed(const Duration(milliseconds: 500));
    throw AppException.network();
  }

  /// Simulate a server error
  Future<void> simulateServerError() async {
    await Future.delayed(const Duration(milliseconds: 500));
    throw AppException.server();
  }
}
