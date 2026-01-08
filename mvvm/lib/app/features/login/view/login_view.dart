import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../viewmodel/login_viewmodel.dart';
import '../../../shared/styles/app_colors.dart';
import '../../../shared/styles/app_spacing.dart';
import '../../../shared/styles/app_typography.dart';
import '../../../shared/strings/auth_strings.dart';
import '../../../shared/widgets/widgets.dart';

/// Login screen view
class LoginView extends GetView<LoginViewModel> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.screenPadding),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: const _LoginContent(),
            ),
          ),
        ),
      ),
    );
  }
}

/// Login form content
class _LoginContent extends GetView<LoginViewModel> {
  const _LoginContent();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: controller.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const _LoginHeader(),
          const SizedBox(height: AppSpacing.xxl),
          const _LoginForm(),
          const SizedBox(height: AppSpacing.md),
          const _LoginOptions(),
          const SizedBox(height: AppSpacing.lg),
          const _LoginButton(),
          const SizedBox(height: AppSpacing.xl),
          const _SignupLink(),
        ],
      ),
    );
  }
}

/// Login header with title and subtitle
class _LoginHeader extends StatelessWidget {
  const _LoginHeader();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Logo
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          ),
          child: const Icon(
            Icons.architecture,
            size: 40,
            color: AppColors.textOnPrimary,
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Text(
          AuthStrings.loginTitle,
          style: AppTypography.h2,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          AuthStrings.loginSubtitle,
          style: AppTypography.bodyMedium.copyWith(
            color: AppColors.textSecondary,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

/// Login form fields
class _LoginForm extends GetView<LoginViewModel> {
  const _LoginForm();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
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
        Obx(() => AppInput(
              controller: controller.passwordController,
              label: AuthStrings.password,
              hint: AuthStrings.passwordHint,
              obscureText: true,
              textInputAction: TextInputAction.done,
              prefixIcon: const Icon(Icons.lock_outlined),
              validator: controller.validatePassword,
              onSubmitted: (_) => controller.login(),
            )),
      ],
    );
  }
}

/// Remember me and forgot password options
class _LoginOptions extends GetView<LoginViewModel> {
  const _LoginOptions();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Remember me
        Row(
          children: [
            Obx(() => Checkbox(
                  value: controller.rememberMe.value,
                  onChanged: controller.toggleRememberMe,
                  activeColor: AppColors.primary,
                )),
            Text(
              AuthStrings.rememberMe,
              style: AppTypography.bodySmall,
            ),
          ],
        ),

        // Forgot password
        TextButton(
          onPressed: controller.goToForgotPassword,
          child: Text(
            AuthStrings.forgotPassword,
            style: AppTypography.bodySmall.copyWith(
              color: AppColors.primary,
            ),
          ),
        ),
      ],
    );
  }
}

/// Login button
class _LoginButton extends GetView<LoginViewModel> {
  const _LoginButton();

  @override
  Widget build(BuildContext context) {
    return Obx(() => AppButton(
          text: AuthStrings.loginButton,
          onPressed: controller.login,
          isLoading: controller.isLoading.value,
        ));
  }
}

/// Signup navigation link
class _SignupLink extends GetView<LoginViewModel> {
  const _SignupLink();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          AuthStrings.dontHaveAccount,
          style: AppTypography.bodyMedium,
        ),
        TextButton(
          onPressed: controller.goToSignup,
          child: Text(
            AuthStrings.signup,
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
