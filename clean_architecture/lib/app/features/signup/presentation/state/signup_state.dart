import '../../../login/domain/entities/user.dart';

/// Enum representing signup states.
enum SignupStateStatus { initial, loading, success, error }

/// State class for signup screen.
class SignupState {
  final SignupStateStatus status;
  final User? user;
  final String? errorMessage;
  final String name;
  final String email;
  final String password;
  final String confirmPassword;
  final bool isPasswordVisible;
  final bool isConfirmPasswordVisible;
  final bool agreedToTerms;

  const SignupState({
    this.status = SignupStateStatus.initial,
    this.user,
    this.errorMessage,
    this.name = '',
    this.email = '',
    this.password = '',
    this.confirmPassword = '',
    this.isPasswordVisible = false,
    this.isConfirmPasswordVisible = false,
    this.agreedToTerms = false,
  });

  /// Creates initial state.
  factory SignupState.initial() => const SignupState();

  /// Creates loading state.
  SignupState loading() =>
      copyWith(status: SignupStateStatus.loading, errorMessage: null);

  /// Creates success state.
  SignupState success(User user) => copyWith(
    status: SignupStateStatus.success,
    user: user,
    errorMessage: null,
  );

  /// Creates error state.
  SignupState error(String message) =>
      copyWith(status: SignupStateStatus.error, errorMessage: message);

  /// Creates a copy with updated values.
  SignupState copyWith({
    SignupStateStatus? status,
    User? user,
    String? errorMessage,
    String? name,
    String? email,
    String? password,
    String? confirmPassword,
    bool? isPasswordVisible,
    bool? isConfirmPasswordVisible,
    bool? agreedToTerms,
  }) {
    return SignupState(
      status: status ?? this.status,
      user: user ?? this.user,
      errorMessage: errorMessage,
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
      isConfirmPasswordVisible:
          isConfirmPasswordVisible ?? this.isConfirmPasswordVisible,
      agreedToTerms: agreedToTerms ?? this.agreedToTerms,
    );
  }

  /// Returns true if passwords match.
  bool get passwordsMatch =>
      password.isNotEmpty &&
      confirmPassword.isNotEmpty &&
      password == confirmPassword;

  /// Returns true if form can be submitted.
  bool get canSubmit =>
      name.isNotEmpty &&
      email.isNotEmpty &&
      password.isNotEmpty &&
      confirmPassword.isNotEmpty &&
      passwordsMatch &&
      agreedToTerms &&
      status != SignupStateStatus.loading;

  @override
  String toString() =>
      'SignupState(status: $status, email: $email, errorMessage: $errorMessage)';
}
