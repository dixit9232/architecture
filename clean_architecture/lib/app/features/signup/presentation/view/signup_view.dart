import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../shared/shared.dart';
import '../controller/signup_controller.dart';
import '../state/signup_state.dart';

/// Signup screen view.
class SignupView extends GetView<SignupController> {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: controller.navigateToLogin,
        ),
      ),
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
          const SizedBox(height: 32),

          // Name field
          _buildNameField(),
          const SizedBox(height: 16),

          // Email field
          _buildEmailField(),
          const SizedBox(height: 16),

          // Password field
          _buildPasswordField(),
          const SizedBox(height: 16),

          // Confirm password field
          _buildConfirmPasswordField(),
          const SizedBox(height: 16),

          // Terms checkbox
          _buildTermsCheckbox(),
          const SizedBox(height: 24),

          // Error message
          _buildErrorMessage(),

          // Signup button
          _buildSignupButton(),
          const SizedBox(height: 24),

          // Login link
          _buildLoginLink(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        Text(AuthStrings.signupTitle, style: AppTextStyles.h3),
        const SizedBox(height: 8),
        Text(
          AuthStrings.createAccountMessage,
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildNameField() {
    final state = controller.state.value;
    return AppTextField(
      controller: controller.nameController,
      labelText: AuthStrings.fullNameLabel,
      hintText: AuthStrings.fullNameHint,
      keyboardType: TextInputType.name,
      textInputAction: TextInputAction.next,
      prefixIcon: const Icon(Icons.person_outlined),
      enabled: state.status != SignupStateStatus.loading,
    );
  }

  Widget _buildEmailField() {
    final state = controller.state.value;
    return AppTextField(
      controller: controller.emailController,
      labelText: AuthStrings.emailLabel,
      hintText: AuthStrings.emailHint,
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.next,
      prefixIcon: const Icon(Icons.email_outlined),
      enabled: state.status != SignupStateStatus.loading,
    );
  }

  Widget _buildPasswordField() {
    final state = controller.state.value;
    return AppTextField(
      controller: controller.passwordController,
      labelText: AuthStrings.passwordLabel,
      hintText: AuthStrings.passwordHint,
      obscureText: !state.isPasswordVisible,
      textInputAction: TextInputAction.next,
      prefixIcon: const Icon(Icons.lock_outlined),
      suffixIcon: IconButton(
        icon: Icon(
          state.isPasswordVisible ? Icons.visibility_off : Icons.visibility,
        ),
        onPressed: controller.togglePasswordVisibility,
      ),
      enabled: state.status != SignupStateStatus.loading,
    );
  }

  Widget _buildConfirmPasswordField() {
    final state = controller.state.value;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppTextField(
          controller: controller.confirmPasswordController,
          labelText: AuthStrings.confirmPasswordLabel,
          hintText: AuthStrings.confirmPasswordHint,
          obscureText: !state.isConfirmPasswordVisible,
          textInputAction: TextInputAction.done,
          prefixIcon: const Icon(Icons.lock_outlined),
          suffixIcon: IconButton(
            icon: Icon(
              state.isConfirmPasswordVisible
                  ? Icons.visibility_off
                  : Icons.visibility,
            ),
            onPressed: controller.toggleConfirmPasswordVisibility,
          ),
          enabled: state.status != SignupStateStatus.loading,
          onSubmitted: (_) => controller.signup(),
        ),
        if (state.confirmPassword.isNotEmpty && !state.passwordsMatch)
          Padding(
            padding: const EdgeInsets.only(top: 8, left: 12),
            child: Text(
              ErrorStrings.passwordMismatch,
              style: AppTextStyles.error,
            ),
          ),
      ],
    );
  }

  Widget _buildTermsCheckbox() {
    final state = controller.state.value;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Checkbox(
          value: state.agreedToTerms,
          onChanged: (_) => controller.toggleAgreedToTerms(),
          activeColor: AppColors.primary,
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 12),
            child: RichText(
              text: TextSpan(
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.textSecondary,
                ),
                children: [
                  const TextSpan(text: AuthStrings.agreeToTermsPrefix),
                  TextSpan(
                    text: AuthStrings.termsAndConditions,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.primary,
                      decoration: TextDecoration.underline,
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = controller.showTerms,
                  ),
                  const TextSpan(text: AuthStrings.andText),
                  TextSpan(
                    text: AuthStrings.privacyPolicy,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.primary,
                      decoration: TextDecoration.underline,
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = controller.showPrivacyPolicy,
                  ),
                ],
              ),
            ),
          ),
        ),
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

  Widget _buildSignupButton() {
    final state = controller.state.value;
    return AppPrimaryButton(
      text: AuthStrings.signupButton,
      onPressed: state.canSubmit ? controller.signup : null,
      isLoading: state.status == SignupStateStatus.loading,
      isEnabled: state.canSubmit,
    );
  }

  Widget _buildLoginLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(AuthStrings.hasAccountText, style: AppTextStyles.bodyMedium),
        AppTextButton(
          text: AuthStrings.loginLinkText,
          onPressed: controller.navigateToLogin,
        ),
      ],
    );
  }
}
