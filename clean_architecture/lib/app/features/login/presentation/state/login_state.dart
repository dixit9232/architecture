import '../../domain/entities/user.dart';

/// Enum representing login states.
enum LoginStateStatus { initial, loading, success, error }

/// State class for login screen.
class LoginState {
  final LoginStateStatus status;
  final User? user;
  final String? errorMessage;
  final String email;
  final String password;
  final bool isPasswordVisible;
  final bool rememberMe;

  const LoginState({
    this.status = LoginStateStatus.initial,
    this.user,
    this.errorMessage,
    this.email = '',
    this.password = '',
    this.isPasswordVisible = false,
    this.rememberMe = false,
  });

  /// Creates initial state.
  factory LoginState.initial() => const LoginState();

  /// Creates loading state.
  LoginState loading() =>
      copyWith(status: LoginStateStatus.loading, errorMessage: null);

  /// Creates success state.
  LoginState success(User user) => copyWith(
    status: LoginStateStatus.success,
    user: user,
    errorMessage: null,
  );

  /// Creates error state.
  LoginState error(String message) =>
      copyWith(status: LoginStateStatus.error, errorMessage: message);

  /// Creates a copy with updated values.
  LoginState copyWith({
    LoginStateStatus? status,
    User? user,
    String? errorMessage,
    String? email,
    String? password,
    bool? isPasswordVisible,
    bool? rememberMe,
  }) {
    return LoginState(
      status: status ?? this.status,
      user: user ?? this.user,
      errorMessage: errorMessage,
      email: email ?? this.email,
      password: password ?? this.password,
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
      rememberMe: rememberMe ?? this.rememberMe,
    );
  }

  /// Returns true if form can be submitted.
  bool get canSubmit =>
      email.isNotEmpty &&
      password.isNotEmpty &&
      status != LoginStateStatus.loading;

  @override
  String toString() =>
      'LoginState(status: $status, email: $email, errorMessage: $errorMessage)';
}
