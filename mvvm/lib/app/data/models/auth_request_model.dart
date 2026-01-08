/// Authentication request model for login
class AuthRequestModel {
  final String email;
  final String password;

  const AuthRequestModel({
    required this.email,
    required this.password,
  });

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
    };
  }

  @override
  String toString() => 'AuthRequestModel(email: $email)';
}

/// Signup request model
class SignupRequestModel {
  final String email;
  final String password;
  final String name;

  const SignupRequestModel({
    required this.email,
    required this.password,
    required this.name,
  });

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
      'name': name,
    };
  }

  @override
  String toString() => 'SignupRequestModel(email: $email, name: $name)';
}
