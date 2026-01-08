import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../viewmodel/signup_viewmodel.dart';
import '../../../shared/styles/app_colors.dart';
import '../../../shared/styles/app_spacing.dart';
import '../../../shared/styles/app_typography.dart';
import '../../../shared/strings/auth_strings.dart';
import '../../../shared/widgets/widgets.dart';

/// Signup screen view
class SignupView extends GetView<SignupViewModel> {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: controller.goToLogin,
        ),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.screenPadding),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: const _SignupContent(),
            ),
          ),
        ),
      ),
    );
  }
}

/// Signup form content
class _SignupContent extends GetView<SignupViewModel> {
  const _SignupContent();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: controller.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const _SignupHeader(),
          const SizedBox(height: AppSpacing.xl),
          const _SignupForm(),
          const SizedBox(height: AppSpacing.md),
          const _TermsCheckbox(),
          const SizedBox(height: AppSpacing.lg),
          const _SignupButton(),
          const SizedBox(height: AppSpacing.xl),
          const _LoginLink(),
        ],
      ),
    );
  }
}

/// Signup header with title and subtitle
class _SignupHeader extends StatelessWidget {
  const _SignupHeader();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          AuthStrings.signupTitle,
          style: AppTypography.h2,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          AuthStrings.signupSubtitle,
          style: AppTypography.bodyMedium.copyWith(
            color: AppColors.textSecondary,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

/// Signup form fields
class _SignupForm extends GetView<SignupViewModel> {
  const _SignupForm();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Name field
        AppInput(
          controller: controller.nameController,
          label: AuthStrings.name,
          hint: AuthStrings.nameHint,
          keyboardType: TextInputType.name,
          textInputAction: TextInputAction.next,
          prefixIcon: const Icon(Icons.person_outlined),
          validator: controller.validateName,
        ),
        const SizedBox(height: AppSpacing.md),

        // Email field
        AppInput(
          controller: controller.emailController,
          label: AuthStrings.email,
          hint: AuthStrings.emailHint,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          prefixIcon: const Icon(Icons.email_outlined),
          validator: controller.validateEmail,
        ),
        const SizedBox(height: AppSpacing.md),

        // Password field
        AppInput(
          controller: controller.passwordController,
          label: AuthStrings.password,
          hint: AuthStrings.passwordHint,
          obscureText: true,
          textInputAction: TextInputAction.next,
          prefixIcon: const Icon(Icons.lock_outlined),
          validator: controller.validatePassword,
        ),
        const SizedBox(height: AppSpacing.md),

        // Confirm password field
        AppInput(
          controller: controller.confirmPasswordController,
          label: AuthStrings.confirmPassword,
          hint: AuthStrings.confirmPasswordHint,
          obscureText: true,
          textInputAction: TextInputAction.done,
          prefixIcon: const Icon(Icons.lock_outlined),
          validator: controller.validateConfirmPassword,
          onSubmitted: (_) => controller.signup(),
        ),
      ],
    );
  }
}

/// Terms and conditions checkbox
class _TermsCheckbox extends GetView<SignupViewModel> {
  const _TermsCheckbox();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Obx(() => Checkbox(
              value: controller.acceptTerms.value,
              onChanged: controller.toggleAcceptTerms,
              activeColor: AppColors.primary,
            )),
        Expanded(
          child: Text.rich(
            TextSpan(
              text: 'I agree to the ',
              style: AppTypography.bodySmall,
              children: [
                TextSpan(
                  text: 'Terms of Service',
                  style: AppTypography.bodySmall.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const TextSpan(text: ' and '),
                TextSpan(
                  text: 'Privacy Policy',
                  style: AppTypography.bodySmall.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Signup button
class _SignupButton extends GetView<SignupViewModel> {
  const _SignupButton();

  @override
  Widget build(BuildContext context) {
    return Obx(() => AppButton(
          text: AuthStrings.signupButton,
          onPressed: controller.signup,
          isLoading: controller.isLoading.value,
        ));
  }
}

/// Login navigation link
class _LoginLink extends GetView<SignupViewModel> {
  const _LoginLink();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          AuthStrings.alreadyHaveAccount,
          style: AppTypography.bodyMedium,
        ),
        TextButton(
          onPressed: controller.goToLogin,
          child: Text(
            AuthStrings.login,
            style: AppTypography.bodyMedium.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
