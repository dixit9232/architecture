/// Login request model for API.
class LoginRequestModel {
  final String email;
  final String password;

  const LoginRequestModel({required this.email, required this.password});

  /// Converts to JSON for API request.
  Map<String, dynamic> toJson() {
    return {'email': email, 'password': password};
  }
}
