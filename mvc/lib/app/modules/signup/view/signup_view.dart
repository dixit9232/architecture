import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/signup_controller.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../../../shared/styles/app_spacing.dart';
import '../../../shared/styles/app_colors.dart';
import '../../../shared/strings/auth_strings.dart';

/// Signup screen view
/// UI only - binds reactively to SignupController
class SignupView extends GetView<SignupController> {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: controller.goToLogin,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.screenPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header
              _buildHeader(),

              const SizedBox(height: AppSpacing.xl),

              // Signup form
              _buildForm(),

              const SizedBox(height: AppSpacing.lg),

              // Signup button
              _buildSignupButton(),

              const SizedBox(height: AppSpacing.xl),

              // Login link
              _buildLoginLink(),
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
          AuthStrings.createAccount,
          style: Get.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          AuthStrings.signupTitle,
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
        // Name field
        AppTextField(
          controller: controller.nameController,
          label: AuthStrings.name,
          hint: AuthStrings.nameHint,
          keyboardType: TextInputType.name,
          textInputAction: TextInputAction.next,
          prefixIcon: const Icon(Icons.person_outline),
        ),

        const SizedBox(height: AppSpacing.md),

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
            textInputAction: TextInputAction.next,
            prefixIcon: const Icon(Icons.lock_outline),
            suffixIcon: IconButton(
              icon: Icon(
                controller.obscurePassword.value
                    ? Icons.visibility_off
                    : Icons.visibility,
              ),
              onPressed: controller.togglePasswordVisibility,
            ),
          ),
        ),

        const SizedBox(height: AppSpacing.md),

        // Confirm password field
        Obx(
          () => AppTextField(
            controller: controller.confirmPasswordController,
            label: AuthStrings.confirmPassword,
            hint: AuthStrings.confirmPasswordHint,
            obscureText: controller.obscureConfirmPassword.value,
            textInputAction: TextInputAction.done,
            prefixIcon: const Icon(Icons.lock_outline),
            suffixIcon: IconButton(
              icon: Icon(
                controller.obscureConfirmPassword.value
                    ? Icons.visibility_off
                    : Icons.visibility,
              ),
              onPressed: controller.toggleConfirmPasswordVisibility,
            ),
            onSubmitted: (_) => controller.signup(),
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

  /// Build signup button
  Widget _buildSignupButton() {
    return Obx(
      () => AppButton(
        text: AuthStrings.signup,
        onPressed: controller.signupState.value.isLoading
            ? null
            : controller.signup,
        isLoading: controller.signupState.value.isLoading,
      ),
    );
  }

  /// Build login link
  Widget _buildLoginLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(AuthStrings.alreadyHaveAccount),
        TextButton(
          onPressed: controller.goToLogin,
          child: const Text(AuthStrings.login),
        ),
      ],
    );
  }
}
