import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/errors/failures.dart';
import '../../../core/usecases/usecase.dart';
import '../../../domain/usecases/auth/login_usecase.dart';
import '../../../domain/usecases/auth/logout_usecase.dart';
import '../../../routes/app_pages.dart';

class AuthController extends GetxController {
  final LoginUseCase _loginUseCase;
  final LogoutUseCase _logoutUseCase;

  AuthController({
    required LoginUseCase loginUseCase,
    required LogoutUseCase logoutUseCase,
  }) : _loginUseCase = loginUseCase,
       _logoutUseCase = logoutUseCase;

  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;
  final RxBool isLoggedIn = false.obs;
  final RxBool isSigningUp = false.obs;

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  final Rx<GlobalKey<FormState>> formKey = GlobalKey<FormState>().obs;
  final Rx<GlobalKey<FormState>> signupFormKey = GlobalKey<FormState>().obs;

  @override
  void onClose() {
    usernameController.dispose();
    passwordController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  Future<void> login() async {
    if (!(formKey.value.currentState?.validate() ?? false)) return;

    isLoading.value = true;
    error.value = '';

    final result = await _loginUseCase(
      LoginParams(
        username: usernameController.text.trim(),
        password: passwordController.text.trim(),
      ),
    );

    isLoading.value = false;

    result.fold((failure) => _handleFailure(failure), (token) {
      isLoggedIn.value = true;
      Get.offAllNamed(Routes.HOME);
    });
  }

  Future<bool> signUp() async {
    if (!(signupFormKey.value.currentState?.validate() ?? false)) return false;

    isSigningUp.value = true;
    error.value = '';

    // For now, we'll simulate a successful signup
    // In a real app, you would call a signup API here
    await Future.delayed(const Duration(seconds: 2));

    isSigningUp.value = false;
    
    // Simulate successful signup
    isLoggedIn.value = true;
    return true;
  }

  Future<void> logout() async {
    final result = await _logoutUseCase(const NoParams());

    result.fold((failure) => Get.snackbar('Error', failure.message), (_) {
      isLoggedIn.value = false;
      Get.offAllNamed(Routes.LOGIN);
    });
  }

  void _handleFailure(Failure failure) {
    switch (failure.runtimeType) {
      case NetworkFailure:
        error.value = 'No internet connection';
        break;
      case UnauthorizedFailure:
        error.value = 'Invalid username or password';
        break;
      default:
        error.value = failure.message;
    }
  }

  String? validateUsername(String? value) {
    if (value == null || value.isEmpty) {
      return 'Username is required';
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < 3) {
      return 'Password must be at least 3 characters';
    }
    return null;
  }
}
