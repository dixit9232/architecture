import 'user_model.dart';

/// Login response model from API.
class LoginResponseModel {
  final UserModel user;
  final String accessToken;
  final String? refreshToken;

  const LoginResponseModel({
    required this.user,
    required this.accessToken,
    this.refreshToken,
  });

  /// Creates model from JSON.
  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      user: UserModel.fromJson(json['user'] as Map<String, dynamic>),
      accessToken: json['accessToken'] as String,
      refreshToken: json['refreshToken'] as String?,
    );
  }

  /// Converts to JSON.
  Map<String, dynamic> toJson() {
    return {
      'user': user.toJson(),
      'accessToken': accessToken,
      'refreshToken': refreshToken,
    };
  }
}
