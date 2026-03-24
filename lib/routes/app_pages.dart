import 'package:get/get.dart';

import '../presentation/bindings/auth_binding.dart';
import '../presentation/bindings/cart_binding.dart';
import '../presentation/bindings/product_binding.dart';
import '../presentation/bindings/user_binding.dart';
import '../presentation/pages/auth/login_page.dart';
import '../presentation/pages/carts/cart_detail_page.dart';
import '../presentation/pages/carts/cart_list_page.dart';
import '../presentation/pages/home_page.dart';
import '../presentation/pages/products/product_detail_page.dart';
import '../presentation/pages/products/product_list_page.dart';
import '../presentation/pages/users/user_detail_page.dart';
import '../presentation/pages/users/user_list_page.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.LOGIN;

  static final routes = [
    // Auth Routes
    GetPage(
      name: Routes.LOGIN,
      page: () => const LoginPage(),
      binding: AuthBinding(),
    ),

    // Home Route
    GetPage(
      name: Routes.HOME,
      page: () => const HomePage(),
      bindings: [AuthBinding(), ProductBinding(), CartBinding(), UserBinding()],
    ),

    // Product Routes
    GetPage(
      name: Routes.PRODUCTS,
      page: () => const ProductListPage(),
      binding: ProductBinding(),
    ),
    GetPage(
      name: Routes.PRODUCT_DETAIL,
      page: () => const ProductDetailPage(),
      binding: ProductBinding(),
    ),

    // Cart Routes
    GetPage(
      name: Routes.CARTS,
      page: () => const CartListPage(),
      binding: CartBinding(),
    ),
    GetPage(
      name: Routes.CART_DETAIL,
      page: () => const CartDetailPage(),
      binding: CartBinding(),
    ),

    // User Routes
    GetPage(
      name: Routes.USERS,
      page: () => const UserListPage(),
      binding: UserBinding(),
    ),
    GetPage(
      name: Routes.USER_DETAIL,
      page: () => const UserDetailPage(),
      binding: UserBinding(),
    ),
  ];
}
