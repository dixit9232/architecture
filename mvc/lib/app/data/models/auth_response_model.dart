import 'user_model.dart';

/// Authentication response model
/// Represents the response from auth API calls
class AuthResponseModel {
  final bool success;
  final String? token;
  final String? refreshToken;
  final UserModel? user;
  final String? message;
  final DateTime? expiresAt;

  const AuthResponseModel({
    required this.success,
    this.token,
    this.refreshToken,
    this.user,
    this.message,
    this.expiresAt,
  });

  /// Create from JSON map
  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    return AuthResponseModel(
      success: json['success'] as bool,
      token: json['token'] as String?,
      refreshToken: json['refresh_token'] as String?,
      user: json['user'] != null
          ? UserModel.fromJson(json['user'] as Map<String, dynamic>)
          : null,
      message: json['message'] as String?,
      expiresAt: json['expires_at'] != null
          ? DateTime.parse(json['expires_at'] as String)
          : null,
    );
  }

  /// Convert to JSON map
  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'token': token,
      'refresh_token': refreshToken,
      'user': user?.toJson(),
      'message': message,
      'expires_at': expiresAt?.toIso8601String(),
    };
  }

  /// Check if response is authenticated
  bool get isAuthenticated => success && token != null && user != null;

  @override
  String toString() =>
      'AuthResponseModel(success: $success, user: ${user?.email})';
}
