import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/datasources/auth_remote_datasource.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/usecases/auth/login_usecase.dart';
import '../../domain/usecases/auth/logout_usecase.dart';
import '../controllers/auth/auth_controller.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    // DataSource
    Get.lazyPut<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(Get.find()),
    );

    // Repository
    Get.lazyPut(
      () => AuthRepositoryImpl(
        remoteDataSource: Get.find(),
        preferences: Get.find<SharedPreferences>(),
      ),
    );

    // UseCases
    Get.lazyPut(() => LoginUseCase(Get.find()));
    Get.lazyPut(() => LogoutUseCase(Get.find()));

    // Controller
    Get.lazyPut(
      () => AuthController(loginUseCase: Get.find(), logoutUseCase: Get.find()),
    );
  }
}
