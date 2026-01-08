/// Signup request model for API.
class SignupRequestModel {
  final String name;
  final String email;
  final String password;

  const SignupRequestModel({
    required this.name,
    required this.email,
    required this.password,
  });

  /// Converts to JSON for API request.
  Map<String, dynamic> toJson() {
    return {'name': name, 'email': email, 'password': password};
  }
}
