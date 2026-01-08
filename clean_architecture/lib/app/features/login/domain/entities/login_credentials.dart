/// Login credentials value object.
class LoginCredentials {
  final String email;
  final String password;

  const LoginCredentials({required this.email, required this.password});

  @override
  String toString() => 'LoginCredentials(email: $email)';
}
