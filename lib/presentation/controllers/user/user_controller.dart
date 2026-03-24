import 'package:get/get.dart';

import '../../../core/errors/failures.dart';
import '../../../domain/entities/user.dart';
import '../../../domain/usecases/users/delete_user_usecase.dart';
import '../../../domain/usecases/users/get_users_usecase.dart';
import '../../../core/usecases/usecase.dart';

class UserController extends GetxController {
  final GetUsersUseCase _getUsersUseCase;
  final DeleteUserUseCase _deleteUserUseCase;

  UserController({
    required GetUsersUseCase getUsersUseCase,
    required DeleteUserUseCase deleteUserUseCase,
  }) : _getUsersUseCase = getUsersUseCase,
       _deleteUserUseCase = deleteUserUseCase;

  final RxList<User> users = <User>[].obs;
  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;
  final RxBool hasData = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchUsers();
  }

  Future<void> fetchUsers() async {
    isLoading.value = true;
    error.value = '';
    hasData.value = false;

    final result = await _getUsersUseCase(const NoParams());

    isLoading.value = false;

    result.fold(
      (failure) {
        error.value = _mapFailureToMessage(failure);
        hasData.value = false;
      },
      (data) {
        users.value = data;
        hasData.value = data.isNotEmpty;
        if (data.isEmpty) {
          error.value = 'No users found';
        }
      },
    );
  }

  Future<void> deleteUser(int id) async {
    final result = await _deleteUserUseCase(id);

    result.fold(
      (failure) => Get.snackbar('Error', _mapFailureToMessage(failure)),
      (_) {
        users.removeWhere((user) => user.id == id);
        Get.snackbar('Success', 'User deleted successfully');
      },
    );
  }

  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case NetworkFailure:
        return 'No internet connection';
      case ServerFailure:
        return 'Server error. Please try again later.';
      case NotFoundFailure:
        return 'User not found';
      default:
        return failure.message;
    }
  }
}
