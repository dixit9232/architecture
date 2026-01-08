/// Signup credentials value object.
class SignupCredentials {
  final String name;
  final String email;
  final String password;
  final String confirmPassword;

  const SignupCredentials({
    required this.name,
    required this.email,
    required this.password,
    required this.confirmPassword,
  });

  /// Returns true if passwords match.
  bool get passwordsMatch => password == confirmPassword;

  @override
  String toString() => 'SignupCredentials(name: $name, email: $email)';
}
