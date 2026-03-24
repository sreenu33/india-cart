import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/errors/failures.dart';
import '../../../domain/entities/user.dart';
import '../../../domain/usecases/users/create_user_usecase.dart';
import '../../../domain/usecases/users/get_user_usecase.dart';
import '../../../domain/usecases/users/update_user_usecase.dart';

class UserDetailController extends GetxController {
  final GetUserUseCase _getUserUseCase;
  final CreateUserUseCase _createUserUseCase;
  final UpdateUserUseCase _updateUserUseCase;

  UserDetailController({
    required GetUserUseCase getUserUseCase,
    required CreateUserUseCase createUserUseCase,
    required UpdateUserUseCase updateUserUseCase,
  }) : _getUserUseCase = getUserUseCase,
       _createUserUseCase = createUserUseCase,
       _updateUserUseCase = updateUserUseCase;

  final Rx<User?> user = Rx<User?>(null);
  final RxBool isLoading = false.obs;
  final RxBool isSaving = false.obs;
  final RxString error = ''.obs;

  // User fields
  final TextEditingController emailController = TextEditingController();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  // Name fields
  final TextEditingController firstnameController = TextEditingController();
  final TextEditingController lastnameController = TextEditingController();

  // Address fields
  final TextEditingController cityController = TextEditingController();
  final TextEditingController streetController = TextEditingController();
  final TextEditingController zipcodeController = TextEditingController();
  final TextEditingController numberController = TextEditingController();
  final TextEditingController latController = TextEditingController();
  final TextEditingController longController = TextEditingController();

  @override
  void onClose() {
    emailController.dispose();
    usernameController.dispose();
    passwordController.dispose();
    phoneController.dispose();
    firstnameController.dispose();
    lastnameController.dispose();
    cityController.dispose();
    streetController.dispose();
    zipcodeController.dispose();
    numberController.dispose();
    latController.dispose();
    longController.dispose();
    super.onClose();
  }

  Future<void> loadUser(int id) async {
    isLoading.value = true;
    error.value = '';

    final result = await _getUserUseCase(id);

    isLoading.value = false;

    result.fold((failure) => error.value = _mapFailureToMessage(failure), (
      data,
    ) {
      user.value = data;
      _populateControllers(data);
    });
  }

  void _populateControllers(User data) {
    emailController.text = data.email;
    usernameController.text = data.username;
    passwordController.text = data.password;
    phoneController.text = data.phone;
    firstnameController.text = data.name.firstname;
    lastnameController.text = data.name.lastname;
    cityController.text = data.address.city;
    streetController.text = data.address.street;
    zipcodeController.text = data.address.zipcode;
    numberController.text = data.address.number.toString();
    latController.text = data.address.geolocation.lat;
    longController.text = data.address.geolocation.long;
  }

  Future<void> saveUser({int? id}) async {
    if (!_validateInputs()) return;

    isSaving.value = true;

    final newUser = User(
      id: id ?? 0,
      email: emailController.text.trim(),
      username: usernameController.text.trim(),
      password: passwordController.text.trim(),
      phone: phoneController.text.trim(),
      name: Name(
        firstname: firstnameController.text.trim(),
        lastname: lastnameController.text.trim(),
      ),
      address: Address(
        city: cityController.text.trim(),
        street: streetController.text.trim(),
        zipcode: zipcodeController.text.trim(),
        number: int.tryParse(numberController.text.trim()) ?? 0,
        geolocation: Geolocation(
          lat: latController.text.trim(),
          long: longController.text.trim(),
        ),
      ),
    );

    final result = id == null
        ? await _createUserUseCase(newUser)
        : await _updateUserUseCase(newUser);

    isSaving.value = false;

    result.fold(
      (failure) => Get.snackbar('Error', _mapFailureToMessage(failure)),
      (savedUser) {
        Get.snackbar(
          'Success',
          id == null
              ? 'User created successfully'
              : 'User updated successfully',
        );
        Get.back(result: true);
      },
    );
  }

  bool _validateInputs() {
    if (emailController.text.trim().isEmpty) {
      Get.snackbar('Error', 'Email is required');
      return false;
    }
    if (usernameController.text.trim().isEmpty) {
      Get.snackbar('Error', 'Username is required');
      return false;
    }
    if (firstnameController.text.trim().isEmpty) {
      Get.snackbar('Error', 'First name is required');
      return false;
    }
    return true;
  }

  void clearControllers() {
    emailController.clear();
    usernameController.clear();
    passwordController.clear();
    phoneController.clear();
    firstnameController.clear();
    lastnameController.clear();
    cityController.clear();
    streetController.clear();
    zipcodeController.clear();
    numberController.clear();
    latController.clear();
    longController.clear();
    user.value = null;
    error.value = '';
  }

  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case NetworkFailure:
        return 'No internet connection';
      case ServerFailure:
        return 'Server error. Please try again later.';
      default:
        return failure.message;
    }
  }
}
