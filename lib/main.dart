import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:fake_store_app/data/datasources/auth_remote_datasource.dart';
import 'package:fake_store_app/data/datasources/cart_remote_datasource.dart';
import 'package:fake_store_app/data/datasources/product_remote_datasource.dart';
import 'package:fake_store_app/data/datasources/user_remote_datasource.dart';
import 'package:fake_store_app/data/repositories/auth_repository_impl.dart';
import 'package:fake_store_app/data/repositories/cart_repository_impl.dart';
import 'package:fake_store_app/data/repositories/product_repository_impl.dart';
import 'package:fake_store_app/data/repositories/user_repository_impl.dart';
import 'package:fake_store_app/domain/repositories/auth_repository.dart';
import 'package:fake_store_app/domain/repositories/cart_repository.dart';
import 'package:fake_store_app/domain/repositories/product_repository.dart';
import 'package:fake_store_app/domain/repositories/user_repository.dart';
import 'package:fake_store_app/domain/usecases/auth/login_usecase.dart';
import 'package:fake_store_app/domain/usecases/auth/logout_usecase.dart';
import 'package:fake_store_app/domain/usecases/carts/delete_cart_usecase.dart';
import 'package:fake_store_app/domain/usecases/carts/get_carts_usecase.dart';
import 'package:fake_store_app/domain/usecases/products/get_products_usecase.dart';
import 'package:fake_store_app/domain/usecases/users/delete_user_usecase.dart';
import 'package:fake_store_app/domain/usecases/users/get_users_usecase.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'core/network/dio_client.dart';
import 'routes/app_pages.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize services
  await _initServices();

  runApp(const MyApp());
}

Future<void> _initServices() async {
  final preferences = await SharedPreferences.getInstance();
  Get.put<SharedPreferences>(preferences);

  Get.put<Connectivity>(Connectivity());

  Get.put<DioClient>(
    DioClient(
      preferences: preferences,
      connectivity: Get.find(),
    ),
  );

  // ================= AUTH =================
  Get.put<AuthRemoteDataSource>(
    AuthRemoteDataSourceImpl(
      Get.find(),
    ),
  );

  Get.put<AuthRepository>(
    AuthRepositoryImpl(
      remoteDataSource: Get.find(),
      preferences: preferences,
    ),
  );

  // ================= PRODUCTS =================
  Get.put<ProductRemoteDataSource>(
    ProductRemoteDataSourceImpl(
      Get.find(),
    ),
  );

  Get.put<ProductRepository>(
    ProductRepositoryImpl(
      Get.find(),
    ),
  );

  Get.put<GetProductsUseCase>(
    GetProductsUseCase(
      Get.find(),
    ),
  );

  Get.put<GetProductsUseCase>(GetProductsUseCase(Get.find()));

  // ================= CART =================
  Get.put<CartRemoteDataSource>(
    CartRemoteDataSourceImpl(
      Get.find(),
    ),
  );

  Get.put<CartRepository>(
    CartRepositoryImpl(
      Get.find(),
    ),
  );

  Get.put<GetCartsUseCase>(
    GetCartsUseCase(
      Get.find(),
    ),
  );

  Get.put<DeleteCartUseCase>(
  DeleteCartUseCase(
    Get.find(),
  ),
);
// Remote datasource
Get.put<UserRemoteDataSource>(
  UserRemoteDataSourceImpl(
     Get.find(),
  ),
);

// Repository
Get.put<UserRepository>(
  UserRepositoryImpl(
     Get.find(),
  ),
);

// Use cases
Get.put<GetUsersUseCase>(
  GetUsersUseCase(
     Get.find(),
  ),
);

// Controller
Get.put<DeleteUserUseCase>(
  DeleteUserUseCase(
     Get.find(),
  ),
);
}
