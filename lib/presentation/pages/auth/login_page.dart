import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/constants/custom_sized_box.dart';
import '../../../core/theme/app_colors.dart';
import '../../controllers/auth/auth_controller.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/loading_widget.dart';

class LoginPage extends GetView<AuthController> {
  const LoginPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: controller.formKey.value,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Logo/Icon
                  Icon(
                    Icons.shopping_bag_outlined,
                    size: 100,
                    color: Theme.of(context).primaryColor,
                  ),
                  const SizedBox(height: 32),

                  // Title
                  Text(
                    AppStrings.loginTitle,
                    style: AppTextStyles.heading2,
                    textAlign: TextAlign.center,
                  ),
                  CustomSizedBox.vExtraSmall,
                  Text(
                    AppStrings.loginSubtitle,
                    style: AppTextStyles.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 32),

                  // Username Field
                  CustomTextField(
                    controller: controller.usernameController,
                    label: AppStrings.username,
                    hint: AppStrings.username,
                    prefixIcon: Icons.person_outline,
                    validator: controller.validateUsername,
                  ),
                  CustomSizedBox.vMedium,

                  // Password Field
                  CustomTextField(
                    controller: controller.passwordController,
                    label: AppStrings.password,
                    hint: AppStrings.password,
                    prefixIcon: Icons.lock_outline,
                    obscureText: true,
                    validator: controller.validatePassword,
                  ),
                  const SizedBox(height: 24),

                  // Error Message
                  Obx(
                    () => controller.error.isNotEmpty
                        ? Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.red.shade50,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.error_outline,
                                  color: Colors.red.shade700,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    controller.error.value,
                                    style: TextStyle(
                                      color: Colors.red.shade700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),
                  const SizedBox(height: 24),

                  // Login Button
                  Obx(
                    () => controller.isLoading.value
                        ? const LoadingWidget()
                        : CustomButton(
                            text: AppStrings.loginButton,
                            onPressed: controller.login,
                            backgroundColor: AppColors.primary,
                          ),
                  ),

                  CustomSizedBox.vExtraLarge,

                  // Sign Up Link
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        AppStrings.dontHaveAccount,
                        style: AppTextStyles.bodyMedium,
                      ),
                      TextButton(
                        onPressed: () => Get.toNamed('/signup'),
                        child: Text(
                          AppStrings.goToSignup,
                          style: AppTextStyles.link,
                        ),
                      ),
                    ],
                  ),

                  CustomSizedBox.vLarge,

                  // Hint
                  Container(
                    padding: CustomSizedBox.paddingSmall,
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        Text(
                          'Demo Credentials',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                        CustomSizedBox.vExtraSmall,
                        Text(
                          'Username: mor_2314\nPassword: 83r5^_',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: AppColors.primary),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
