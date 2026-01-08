import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/base/base_viewmodel.dart';
import '../../../core/validation/validation_service.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../routes/app_routes.dart';
import '../../../shared/widgets/app_snackbar.dart';
import '../../../shared/strings/auth_strings.dart';

/// Login screen ViewModel
/// Handles login form state and authentication
class LoginViewModel extends BaseViewModel {
  final AuthRepository _authRepository;

  LoginViewModel({AuthRepository? authRepository})
      : _authRepository = authRepository ?? AuthRepository();

  // Form controllers
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  // Form state
  final RxBool rememberMe = false.obs;
  final RxBool obscurePassword = true.obs;

  // Validation errors
  final RxnString emailError = RxnString();
  final RxnString passwordError = RxnString();

  @override
  void onInit() {
    super.onInit();
    // Pre-fill with test credentials for demo
    emailController.text = 'test@example.com';
    passwordController.text = 'password123';
  }

  /// Validate email field
  String? validateEmail(String? value) {
    final error = ValidationService.validateEmail(value);
    emailError.value = error;
    return error;
  }

  /// Validate password field
  String? validatePassword(String? value) {
    final error = ValidationService.validatePassword(value);
    passwordError.value = error;
    return error;
  }

  /// Toggle password visibility
  void togglePasswordVisibility() {
    obscurePassword.value = !obscurePassword.value;
  }

  /// Toggle remember me
  void toggleRememberMe(bool? value) {
    rememberMe.value = value ?? false;
  }

  /// Perform login
  Future<void> login() async {
    // Validate form
    if (!formKey.currentState!.validate()) {
      return;
    }

    await executeAsync(
      operation: () => _authRepository.login(
        email: emailController.text.trim(),
        password: passwordController.text,
      ),
      onSuccess: (response) {
        AppSnackbar.showSuccess(AuthStrings.loginSuccess);
        // Navigate to home (for now, just show success)
        // In a real app: Get.offAllNamed(AppRoutes.home);
      },
      onError: (error) {
        AppSnackbar.showError(error.message);
      },
    );
  }

  /// Navigate to signup
  void goToSignup() {
    Get.toNamed(AppRoutes.signup);
  }

  /// Navigate to forgot password
  void goToForgotPassword() {
    // Implement forgot password navigation
    AppSnackbar.showInfo('Forgot password feature coming soon!');
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
