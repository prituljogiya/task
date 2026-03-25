import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/auth_controller.dart';
import '../../core/app_constants.dart';
import '../../widgets/app_primary_button.dart';
import '../../widgets/app_svg_illustration.dart';
import '../../widgets/app_text.dart';
import '../../widgets/app_text_action_button.dart';
import '../../widgets/auth_text_field.dart';

class LoginScreen extends GetView<AuthController> {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: _buildBody(context),
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.sm,
            AppSpacing.lg,
            AppSpacing.sm + bottomInset,
          ),
          physics: const AlwaysScrollableScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AppSvgIllustration(
                    assetPath: AppAssets.loginIllustration),
                const SizedBox(height: AppSpacing.lg),
                GestureDetector(
                  onTap: controller.prefillDemoCredentials,
                  child: AppText(
                    AppStrings.login,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                _buildFormFields(context),
                const SizedBox(height: AppSpacing.lg),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFormFields(BuildContext context) {
    return Obx(
      () => Column(
        children: [
          AuthTextField(
            hintText: AppStrings.username,
            controller: controller.emailController,
            keyboardType: TextInputType.emailAddress,
            prefixIcon: Icons.person_outline_rounded,
            onChanged: controller.onEmailChanged,
            errorText: controller.emailError.value,
            textInputAction: TextInputAction.next,
            onSubmitted: (_) => FocusScope.of(context).nextFocus(),
          ),
          const SizedBox(height: AppSpacing.md),
          AuthTextField(
            hintText: AppStrings.password,
            controller: controller.passwordController,
            keyboardType: TextInputType.visiblePassword,
            prefixIcon: Icons.lock_outline_rounded,
            onChanged: controller.onPasswordChanged,
            errorText: controller.passwordError.value,
            obscureText: !controller.isPasswordVisible.value,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => controller.onLoginPressed(),
            suffixIcon: controller.isPasswordVisible.value
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
            suffixIconOnTap: controller.togglePasswordVisibility,
          ),
          AppTextActionButton(
            label: AppStrings.forgotPassword,
            onPressed: () {},
          ),
          const SizedBox(height: AppSpacing.lg),
          AppPrimaryButton(
            text: AppStrings.login,
            enabled: controller.isFormValid.value,
            isLoading: controller.isLoading.value,
            onPressed: controller.onLoginPressed,
          ),
        ],
      ),
    );
  }
}
