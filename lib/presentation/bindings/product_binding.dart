import 'package:get/get.dart';

import '../../data/datasources/product_remote_datasource.dart';
import '../../data/repositories/product_repository_impl.dart';
import '../../domain/usecases/products/create_product_usecase.dart';
import '../../domain/usecases/products/delete_product_usecase.dart';
import '../../domain/usecases/products/get_product_usecase.dart';
import '../../domain/usecases/products/get_products_usecase.dart';
import '../../domain/usecases/products/update_product_usecase.dart';
import '../controllers/product/product_controller.dart';
import '../controllers/product/product_detail_controller.dart';

class ProductBinding extends Bindings {
  @override
  void dependencies() {
    // DataSource
    Get.lazyPut<ProductRemoteDataSource>(
      () => ProductRemoteDataSourceImpl(Get.find()),
    );

    // Repository
    Get.lazyPut(() => ProductRepositoryImpl(Get.find()));

    // UseCases
    Get.lazyPut(() => GetProductsUseCase(Get.find()));
    Get.lazyPut(() => GetProductUseCase(Get.find()));
    Get.lazyPut(() => CreateProductUseCase(Get.find()));
    Get.lazyPut(() => UpdateProductUseCase(Get.find()));
    Get.lazyPut(() => DeleteProductUseCase(Get.find()));

    // Controllers
    Get.lazyPut(
      () => ProductController(
        getProductsUseCase: Get.find(),
        deleteProductUseCase: Get.find(),
      ),
    );

    Get.lazyPut(
      () => ProductDetailController(
        getProductUseCase: Get.find(),
        createProductUseCase: Get.find(),
        updateProductUseCase: Get.find(),
      ),
    );
  }
}
