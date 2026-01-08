import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/base/base_controller.dart';
import '../../../core/network/api_state.dart';
import '../../../data/models/auth_response_model.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../routes/app_routes.dart';
import '../../../shared/strings/auth_strings.dart';
import '../../../shared/utils/snackbar_utils.dart';

/// Login screen controller
/// Handles login form and authentication
class LoginController extends BaseController {
  final AuthRepository _authRepository = Get.find<AuthRepository>();

  /// Text controllers
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  /// Form key
  final formKey = GlobalKey<FormState>();

  /// Password visibility toggle
  final RxBool obscurePassword = true.obs;

  /// Login state
  final Rx<ApiState<AuthResponseModel>> loginState =
      Rx<ApiState<AuthResponseModel>>(ApiState.initial());

  /// Toggle password visibility
  void togglePasswordVisibility() {
    obscurePassword.value = !obscurePassword.value;
  }

  /// Perform login
  Future<void> login() async {
    // Clear previous errors
    clearError();

    final email = emailController.text.trim();
    final password = passwordController.text;

    // Basic validation (structure only - no logic)
    if (email.isEmpty || password.isEmpty) {
      errorMessage = AuthStrings.emailRequired;
      return;
    }

    // Set loading state
    loginState.value = ApiState.loading();

    // Execute login with async handling
    final result = await executeAsync<AuthResponseModel>(
      operation: () => _authRepository.login(
        email: email,
        password: password,
      ),
    );

    // Update state based on result
    loginState.value = result;

    if (result.isSuccess) {
      SnackbarUtils.showSuccess(AuthStrings.loginSuccess);
      // Navigate to home (for now, just show success)
      // Get.offAllNamed(AppRoutes.home);
    } else if (result.isError) {
      SnackbarUtils.showError(result.errorMessage ?? '');
    }
  }

  /// Navigate to signup
  void goToSignup() {
    Get.toNamed(AppRoutes.signup);
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
