import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/base/base_viewmodel.dart';
import '../../../core/validation/validation_service.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../routes/app_routes.dart';
import '../../../shared/widgets/app_snackbar.dart';
import '../../../shared/strings/auth_strings.dart';

/// Signup screen ViewModel
/// Handles signup form state and registration
class SignupViewModel extends BaseViewModel {
  final AuthRepository _authRepository;

  SignupViewModel({AuthRepository? authRepository})
      : _authRepository = authRepository ?? AuthRepository();

  // Form controllers
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  // Form state
  final RxBool acceptTerms = false.obs;

  /// Validate name field
  String? validateName(String? value) {
    return ValidationService.validateName(value);
  }

  /// Validate email field
  String? validateEmail(String? value) {
    return ValidationService.validateEmail(value);
  }

  /// Validate password field
  String? validatePassword(String? value) {
    return ValidationService.validatePassword(value);
  }

  /// Validate confirm password field
  String? validateConfirmPassword(String? value) {
    return ValidationService.validateConfirmPassword(
      value,
      passwordController.text,
    );
  }

  /// Toggle accept terms
  void toggleAcceptTerms(bool? value) {
    acceptTerms.value = value ?? false;
  }

  /// Perform signup
  Future<void> signup() async {
    // Validate form
    if (!formKey.currentState!.validate()) {
      return;
    }

    // Check terms acceptance
    if (!acceptTerms.value) {
      AppSnackbar.showWarning('Please accept the terms and conditions');
      return;
    }

    await executeAsync(
      operation: () => _authRepository.signup(
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text,
      ),
      onSuccess: (response) {
        AppSnackbar.showSuccess(AuthStrings.signupSuccess);
        // Navigate to login or home
        Get.offAllNamed(AppRoutes.login);
      },
      onError: (error) {
        AppSnackbar.showError(error.message);
      },
    );
  }

  /// Navigate back to login
  void goToLogin() {
    Get.back();
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
