import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/base/base_controller.dart';
import '../../../core/network/api_state.dart';
import '../../../data/models/auth_response_model.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../routes/app_routes.dart';
import '../../../shared/strings/auth_strings.dart';
import '../../../shared/utils/snackbar_utils.dart';

/// Signup screen controller
/// Handles signup form and registration
class SignupController extends BaseController {
  final AuthRepository _authRepository = Get.find<AuthRepository>();

  /// Text controllers
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  /// Form key
  final formKey = GlobalKey<FormState>();

  /// Password visibility toggles
  final RxBool obscurePassword = true.obs;
  final RxBool obscureConfirmPassword = true.obs;

  /// Signup state
  final Rx<ApiState<AuthResponseModel>> signupState =
      Rx<ApiState<AuthResponseModel>>(ApiState.initial());

  /// Toggle password visibility
  void togglePasswordVisibility() {
    obscurePassword.value = !obscurePassword.value;
  }

  /// Toggle confirm password visibility
  void toggleConfirmPasswordVisibility() {
    obscureConfirmPassword.value = !obscureConfirmPassword.value;
  }

  /// Perform signup
  Future<void> signup() async {
    // Clear previous errors
    clearError();

    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text;
    final confirmPassword = confirmPasswordController.text;

    // Basic validation (structure only - no logic)
    if (name.isEmpty) {
      errorMessage = AuthStrings.nameRequired;
      return;
    }

    if (email.isEmpty) {
      errorMessage = AuthStrings.emailRequired;
      return;
    }

    if (password.isEmpty) {
      errorMessage = AuthStrings.passwordRequired;
      return;
    }

    if (password != confirmPassword) {
      errorMessage = AuthStrings.passwordsDoNotMatch;
      return;
    }

    // Set loading state
    signupState.value = ApiState.loading();

    // Execute signup with async handling
    final result = await executeAsync<AuthResponseModel>(
      operation: () => _authRepository.signup(
        email: email,
        password: password,
        name: name,
      ),
    );

    // Update state based on result
    signupState.value = result;

    if (result.isSuccess) {
      SnackbarUtils.showSuccess(AuthStrings.signupSuccess);
      // Navigate back to login
      Get.offNamed(AppRoutes.login);
    } else if (result.isError) {
      SnackbarUtils.showError(result.errorMessage ?? '');
    }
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
