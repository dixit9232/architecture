import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../routes/app_routes.dart';
import '../../../../shared/utils/snackbar_utils.dart';
import '../../domain/entities/login_credentials.dart';
import '../../domain/usecases/login_usecase.dart';
import '../state/login_state.dart';

/// Controller for login screen.
/// Manages login form state and authentication.
class LoginController extends GetxController {
  final LoginUseCase _loginUseCase;

  LoginController({required LoginUseCase loginUseCase})
    : _loginUseCase = loginUseCase;

  /// Observable state.
  final Rx<LoginState> state = LoginState.initial().obs;

  /// Text editing controllers.
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  /// Form key for validation.
  final formKey = GlobalKey<FormState>();

  @override
  void onInit() {
    super.onInit();
    // Listen to text field changes
    emailController.addListener(_onEmailChanged);
    passwordController.addListener(_onPasswordChanged);
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  /// Handles email field changes.
  void _onEmailChanged() {
    state.value = state.value.copyWith(email: emailController.text);
  }

  /// Handles password field changes.
  void _onPasswordChanged() {
    state.value = state.value.copyWith(password: passwordController.text);
  }

  /// Toggles password visibility.
  void togglePasswordVisibility() {
    state.value = state.value.copyWith(
      isPasswordVisible: !state.value.isPasswordVisible,
    );
  }

  /// Toggles remember me checkbox.
  void toggleRememberMe() {
    state.value = state.value.copyWith(rememberMe: !state.value.rememberMe);
  }

  /// Handles login button press.
  Future<void> login() async {
    if (!state.value.canSubmit) return;

    state.value = state.value.loading();

    final credentials = LoginCredentials(
      email: state.value.email,
      password: state.value.password,
    );

    final result = await _loginUseCase(credentials);

    result.when(
      success: (user) {
        state.value = state.value.success(user);
        SnackbarUtils.showSuccess('Welcome back, ${user.name ?? user.email}!');
        // Navigate to home (placeholder - navigating to login success for demo)
        _navigateToHome();
      },
      error: (failure) {
        state.value = state.value.error(failure.message);
        SnackbarUtils.showError(failure.message);
      },
    );
  }

  /// Navigates to signup screen.
  void navigateToSignup() {
    Get.toNamed(AppRoutes.signup);
  }

  /// Navigates to home screen.
  void _navigateToHome() {
    // TODO: Navigate to home screen when implemented
    // For now, just show success message
  }

  /// Navigates to forgot password screen.
  void navigateToForgotPassword() {
    // TODO: Implement forgot password navigation
    SnackbarUtils.showInfo('Forgot password feature coming soon!');
  }
}
