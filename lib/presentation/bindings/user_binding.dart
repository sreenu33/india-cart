import 'package:get/get.dart';

import '../../data/datasources/user_remote_datasource.dart';
import '../../data/repositories/user_repository_impl.dart';
import '../../domain/usecases/users/create_user_usecase.dart';
import '../../domain/usecases/users/delete_user_usecase.dart';
import '../../domain/usecases/users/get_user_usecase.dart';
import '../../domain/usecases/users/get_users_usecase.dart';
import '../../domain/usecases/users/update_user_usecase.dart';
import '../controllers/user/user_controller.dart';
import '../controllers/user/user_detail_controller.dart';

class UserBinding extends Bindings {
  @override
  void dependencies() {
    // DataSource
    Get.lazyPut<UserRemoteDataSource>(
      () => UserRemoteDataSourceImpl(Get.find()),
    );

    // Repository
    Get.lazyPut(() => UserRepositoryImpl(Get.find()));

    // UseCases
    Get.lazyPut(() => GetUsersUseCase(Get.find()));
    Get.lazyPut(() => GetUserUseCase(Get.find()));
    Get.lazyPut(() => CreateUserUseCase(Get.find()));
    Get.lazyPut(() => UpdateUserUseCase(Get.find()));
    Get.lazyPut(() => DeleteUserUseCase(Get.find()));

    // Controllers
    Get.lazyPut(
      () => UserController(
        getUsersUseCase: Get.find(),
        deleteUserUseCase: Get.find(),
      ),
    );

    Get.lazyPut(
      () => UserDetailController(
        getUserUseCase: Get.find(),
        createUserUseCase: Get.find(),
        updateUserUseCase: Get.find(),
      ),
    );
  }
}
