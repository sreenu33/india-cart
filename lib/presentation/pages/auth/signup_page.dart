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

class SignupPage extends StatelessWidget {
  final AuthController controller = Get.find<AuthController>();

  SignupPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: CustomSizedBox.formPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Back Button
              IconButton(
                onPressed: () => Get.back(),
                icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
                tooltip: 'Go Back',
              ),
              
              CustomSizedBox.vLarge,
              
              // Header
              Text(
                AppStrings.signupTitle,
                style: AppTextStyles.heading1,
              ),
              CustomSizedBox.vExtraSmall,
              Text(
                AppStrings.signupSubtitle,
                style: AppTextStyles.bodyMedium,
              ),
              
              CustomSizedBox.vHuge,
              
              // Form
              Form(
                key: controller.signupFormKey.value,
                child: Column(
                  children: [
                    // First Name
                    CustomTextField(
                      controller: controller.firstNameController,
                      label: AppStrings.firstName,
                      hint: AppStrings.firstName,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return AppStrings.firstNameRequired;
                        }
                        return null;
                      },
                      prefixIcon: Icons.person_outline,
                    ),
                    CustomSizedBox.vMedium,
                    
                    // Last Name
                    CustomTextField(
                      controller: controller.lastNameController,
                      label: AppStrings.lastName,
                      hint: AppStrings.lastName,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return AppStrings.lastNameRequired;
                        }
                        return null;
                      },
                      prefixIcon: Icons.person_outline,
                    ),
                    CustomSizedBox.vMedium,
                    
                    // Email
                    CustomTextField(
                      controller: controller.emailController,
                      label: AppStrings.email,
                      hint: AppStrings.email,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return AppStrings.emailRequired;
                        }
                        if (!GetUtils.isEmail(value)) {
                          return AppStrings.emailInvalid;
                        }
                        return null;
                      },
                      prefixIcon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    CustomSizedBox.vMedium,
                    
                    // Username
                    CustomTextField(
                      controller: controller.usernameController,
                      label: AppStrings.username,
                      hint: AppStrings.username,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Username is required';
                        }
                        return null;
                      },
                      prefixIcon: Icons.person_outline,
                    ),
                    CustomSizedBox.vMedium,
                    
                    // Password
                    CustomTextField(
                      controller: controller.passwordController,
                      label: AppStrings.password,
                      hint: AppStrings.password,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Password is required';
                        }
                        if (value.length < 6) {
                          return AppStrings.passwordTooShort;
                        }
                        return null;
                      },
                      prefixIcon: Icons.lock_outline,
                      obscureText: true,
                    ),
                    CustomSizedBox.vMedium,
                    
                    // Confirm Password
                    CustomTextField(
                      controller: controller.confirmPasswordController,
                      label: AppStrings.confirmPassword,
                      hint: AppStrings.confirmPassword,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return AppStrings.confirmPasswordRequired;
                        }
                        if (value != controller.passwordController.text) {
                          return AppStrings.passwordsDoNotMatch;
                        }
                        return null;
                      },
                      prefixIcon: Icons.lock_outline,
                      obscureText: true,
                    ),
                    
                    CustomSizedBox.vLarge,
                    
                    // Sign Up Button
                    Obx(() => CustomButton(
                      onPressed: _signUpCallback,
                      text: AppStrings.signupButton,
                      isLoading: controller.isSigningUp.value,
                      backgroundColor: AppColors.primary,
                    )),
                    
                    CustomSizedBox.vExtraLarge,
                    
                    // Login Link
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          AppStrings.alreadyHaveAccount,
                          style: AppTextStyles.bodyMedium,
                        ),
                        TextButton(
                          onPressed: () => Get.back(),
                          child: Text(
                            AppStrings.goToLogin,
                            style: AppTextStyles.link,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _signUp() async {
    final formKey = controller.signupFormKey.value;
    if (formKey != null && (formKey.currentState?.validate() ?? false)) {
      final result = await controller.signUp();
      if (result) {
        Get.snackbar(
          AppStrings.success,
          AppStrings.signupSuccess,
          backgroundColor: AppColors.success,
          colorText: AppColors.textWhite,
        );
        Get.offAllNamed('/home');
      }
    }
  }

  void _handleSignUp() {
    _signUp().catchError((error) {
      // Handle any errors that might occur during signup
      // Error handling is done in the controller
    });
  }

  VoidCallback? get _signUpCallback {
    return controller.isSigningUp.value ? null : _handleSignUp;
  }
}