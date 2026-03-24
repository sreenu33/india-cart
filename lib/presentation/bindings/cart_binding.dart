import 'package:get/get.dart';

import '../../data/datasources/cart_remote_datasource.dart';
import '../../data/repositories/cart_repository_impl.dart';
import '../../domain/usecases/carts/create_cart_usecase.dart';
import '../../domain/usecases/carts/delete_cart_usecase.dart';
import '../../domain/usecases/carts/get_cart_usecase.dart';
import '../../domain/usecases/carts/get_carts_usecase.dart';
import '../../domain/usecases/carts/update_cart_usecase.dart';
import '../controllers/cart/cart_controller.dart';
import '../controllers/cart/cart_detail_controller.dart';

class CartBinding extends Bindings {
  @override
  void dependencies() {
    // DataSource
    Get.lazyPut<CartRemoteDataSource>(
      () => CartRemoteDataSourceImpl(Get.find()),
    );

    // Repository
    Get.lazyPut(() => CartRepositoryImpl(Get.find()));

    // UseCases
    Get.lazyPut(() => GetCartsUseCase(Get.find()));
    Get.lazyPut(() => GetCartUseCase(Get.find()));
    Get.lazyPut(() => CreateCartUseCase(Get.find()));
    Get.lazyPut(() => UpdateCartUseCase(Get.find()));
    Get.lazyPut(() => DeleteCartUseCase(Get.find()));

    // Controllers
    Get.lazyPut(
      () => CartController(
        getCartsUseCase: Get.find(),
        deleteCartUseCase: Get.find(),
      ),
    );

    Get.lazyPut(
      () => CartDetailController(
        getCartUseCase: Get.find(),
        createCartUseCase: Get.find(),
        updateCartUseCase: Get.find(),
      ),
    );
  }
}
