import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../shared/shared.dart';
import '../controller/login_controller.dart';
import '../state/login_state.dart';

/// Login screen view.
class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Obx(() => _buildContent()),
          ),
        ),
      ),
    );
  }

  Widget _buildContent() {
    return Form(
      key: controller.formKey,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header
          _buildHeader(),
          const SizedBox(height: 48),

          // Email field
          _buildEmailField(),
          const SizedBox(height: 16),

          // Password field
          _buildPasswordField(),
          const SizedBox(height: 8),

          // Forgot password link
          _buildForgotPasswordLink(),
          const SizedBox(height: 8),

          // Remember me checkbox
          _buildRememberMe(),
          const SizedBox(height: 24),

          // Error message
          _buildErrorMessage(),

          // Login button
          _buildLoginButton(),
          const SizedBox(height: 24),

          // Sign up link
          _buildSignupLink(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        // Logo
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Icon(
            Icons.architecture,
            size: 48,
            color: AppColors.white,
          ),
        ),
        const SizedBox(height: 24),
        Text(AuthStrings.loginTitle, style: AppTextStyles.h3),
        const SizedBox(height: 8),
        Text(
          AuthStrings.welcomeBackMessage,
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildEmailField() {
    return AppTextField(
      controller: controller.emailController,
      labelText: AuthStrings.emailLabel,
      hintText: AuthStrings.emailHint,
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.next,
      prefixIcon: const Icon(Icons.email_outlined),
      enabled: controller.state.value.status != LoginStateStatus.loading,
    );
  }

  Widget _buildPasswordField() {
    final state = controller.state.value;
    return AppTextField(
      controller: controller.passwordController,
      labelText: AuthStrings.passwordLabel,
      hintText: AuthStrings.passwordHint,
      obscureText: !state.isPasswordVisible,
      textInputAction: TextInputAction.done,
      prefixIcon: const Icon(Icons.lock_outlined),
      suffixIcon: IconButton(
        icon: Icon(
          state.isPasswordVisible ? Icons.visibility_off : Icons.visibility,
        ),
        onPressed: controller.togglePasswordVisibility,
      ),
      enabled: state.status != LoginStateStatus.loading,
      onSubmitted: (_) => controller.login(),
    );
  }

  Widget _buildForgotPasswordLink() {
    return Align(
      alignment: Alignment.centerRight,
      child: AppTextButton(
        text: AuthStrings.forgotPasswordButton,
        onPressed: controller.navigateToForgotPassword,
      ),
    );
  }

  Widget _buildRememberMe() {
    final state = controller.state.value;
    return Row(
      children: [
        Checkbox(
          value: state.rememberMe,
          onChanged: (_) => controller.toggleRememberMe(),
          activeColor: AppColors.primary,
        ),
        Text(AuthStrings.rememberMeLabel, style: AppTextStyles.bodyMedium),
      ],
    );
  }

  Widget _buildErrorMessage() {
    final state = controller.state.value;
    if (state.errorMessage == null) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.error.withAlpha(25),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.error.withAlpha(75)),
        ),
        child: Row(
          children: [
            const Icon(Icons.error_outline, color: AppColors.error, size: 20),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                state.errorMessage!,
                style: AppTextStyles.bodySmall.copyWith(color: AppColors.error),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoginButton() {
    final state = controller.state.value;
    return AppPrimaryButton(
      text: AuthStrings.loginButton,
      onPressed: state.canSubmit ? controller.login : null,
      isLoading: state.status == LoginStateStatus.loading,
      isEnabled: state.canSubmit,
    );
  }

  Widget _buildSignupLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(AuthStrings.noAccountText, style: AppTextStyles.bodyMedium),
        AppTextButton(
          text: AuthStrings.signupLinkText,
          onPressed: controller.navigateToSignup,
        ),
      ],
    );
  }
}
