import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../routes/app_routes.dart';
import '../../../../shared/utils/snackbar_utils.dart';
import '../../domain/entities/signup_credentials.dart';
import '../../domain/usecases/signup_usecase.dart';
import '../state/signup_state.dart';

/// Controller for signup screen.
/// Manages signup form state and registration.
class SignupController extends GetxController {
  final SignupUseCase _signupUseCase;

  SignupController({required SignupUseCase signupUseCase})
    : _signupUseCase = signupUseCase;

  /// Observable state.
  final Rx<SignupState> state = SignupState.initial().obs;

  /// Text editing controllers.
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  /// Form key for validation.
  final formKey = GlobalKey<FormState>();

  @override
  void onInit() {
    super.onInit();
    // Listen to text field changes
    nameController.addListener(_onNameChanged);
    emailController.addListener(_onEmailChanged);
    passwordController.addListener(_onPasswordChanged);
    confirmPasswordController.addListener(_onConfirmPasswordChanged);
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  /// Handles name field changes.
  void _onNameChanged() {
    state.value = state.value.copyWith(name: nameController.text);
  }

  /// Handles email field changes.
  void _onEmailChanged() {
    state.value = state.value.copyWith(email: emailController.text);
  }

  /// Handles password field changes.
  void _onPasswordChanged() {
    state.value = state.value.copyWith(password: passwordController.text);
  }

  /// Handles confirm password field changes.
  void _onConfirmPasswordChanged() {
    state.value = state.value.copyWith(
      confirmPassword: confirmPasswordController.text,
    );
  }

  /// Toggles password visibility.
  void togglePasswordVisibility() {
    state.value = state.value.copyWith(
      isPasswordVisible: !state.value.isPasswordVisible,
    );
  }

  /// Toggles confirm password visibility.
  void toggleConfirmPasswordVisibility() {
    state.value = state.value.copyWith(
      isConfirmPasswordVisible: !state.value.isConfirmPasswordVisible,
    );
  }

  /// Toggles terms agreement.
  void toggleAgreedToTerms() {
    state.value = state.value.copyWith(
      agreedToTerms: !state.value.agreedToTerms,
    );
  }

  /// Handles signup button press.
  Future<void> signup() async {
    if (!state.value.canSubmit) return;

    state.value = state.value.loading();

    final credentials = SignupCredentials(
      name: state.value.name,
      email: state.value.email,
      password: state.value.password,
      confirmPassword: state.value.confirmPassword,
    );

    final result = await _signupUseCase(credentials);

    result.when(
      success: (user) {
        state.value = state.value.success(user);
        SnackbarUtils.showSuccess('Account created successfully!');
        // Navigate to login
        Get.offNamed(AppRoutes.login);
      },
      error: (failure) {
        state.value = state.value.error(failure.message);
        SnackbarUtils.showError(failure.message);
      },
    );
  }

  /// Navigates to login screen.
  void navigateToLogin() {
    Get.back();
  }

  /// Shows terms and conditions.
  void showTerms() {
    SnackbarUtils.showInfo('Terms and Conditions coming soon!');
  }

  /// Shows privacy policy.
  void showPrivacyPolicy() {
    SnackbarUtils.showInfo('Privacy Policy coming soon!');
  }
}
