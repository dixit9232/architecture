import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/login_controller.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../../../shared/styles/app_spacing.dart';
import '../../../shared/styles/app_colors.dart';
import '../../../shared/strings/auth_strings.dart';

/// Login screen view
/// UI only - binds reactively to LoginController
class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.screenPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: AppSpacing.xxl),

              // Header
              _buildHeader(),

              const SizedBox(height: AppSpacing.xxl),

              // Login form
              _buildForm(),

              const SizedBox(height: AppSpacing.lg),

              // Login button
              _buildLoginButton(),

              const SizedBox(height: AppSpacing.md),

              // Forgot password link
              _buildForgotPasswordLink(),

              const SizedBox(height: AppSpacing.xxl),

              // Signup link
              _buildSignupLink(),
            ],
          ),
        ),
      ),
    );
  }

  /// Build header section
  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AuthStrings.welcomeBack,
          style: Get.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          AuthStrings.loginTitle,
          style: Get.textTheme.titleMedium?.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  /// Build form section
  Widget _buildForm() {
    return Column(
      children: [
        // Email field
        AppTextField(
          controller: controller.emailController,
          label: AuthStrings.email,
          hint: AuthStrings.emailHint,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          prefixIcon: const Icon(Icons.email_outlined),
        ),

        const SizedBox(height: AppSpacing.md),

        // Password field
        Obx(
          () => AppTextField(
            controller: controller.passwordController,
            label: AuthStrings.password,
            hint: AuthStrings.passwordHint,
            obscureText: controller.obscurePassword.value,
            textInputAction: TextInputAction.done,
            prefixIcon: const Icon(Icons.lock_outline),
            suffixIcon: IconButton(
              icon: Icon(
                controller.obscurePassword.value
                    ? Icons.visibility_off
                    : Icons.visibility,
              ),
              onPressed: controller.togglePasswordVisibility,
            ),
            onSubmitted: (_) => controller.login(),
          ),
        ),

        // Error message
        Obx(
          () => controller.errorMessage != null
              ? Padding(
                  padding: const EdgeInsets.only(top: AppSpacing.sm),
                  child: Text(
                    controller.errorMessage!,
                    style: const TextStyle(color: AppColors.error),
                  ),
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }

  /// Build login button
  Widget _buildLoginButton() {
    return Obx(
      () => AppButton(
        text: AuthStrings.login,
        onPressed: controller.loginState.value.isLoading
            ? null
            : controller.login,
        isLoading: controller.loginState.value.isLoading,
      ),
    );
  }

  /// Build forgot password link
  Widget _buildForgotPasswordLink() {
    return TextButton(
      onPressed: () {
        // TODO: Navigate to forgot password
      },
      child: const Text(AuthStrings.forgotPassword),
    );
  }

  /// Build signup link
  Widget _buildSignupLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(AuthStrings.dontHaveAccount),
        TextButton(
          onPressed: controller.goToSignup,
          child: const Text(AuthStrings.signup),
        ),
      ],
    );
  }
}
