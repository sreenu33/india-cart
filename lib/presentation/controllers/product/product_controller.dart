import 'package:get/get.dart';

import '../../../core/errors/failures.dart';
import '../../../domain/entities/product.dart';
import '../../../domain/usecases/products/delete_product_usecase.dart';
import '../../../domain/usecases/products/get_products_usecase.dart';
import '../../../core/usecases/usecase.dart';

class ProductController extends GetxController {
  final GetProductsUseCase _getProductsUseCase;
  final DeleteProductUseCase _deleteProductUseCase;

  ProductController({
    required GetProductsUseCase getProductsUseCase,
    required DeleteProductUseCase deleteProductUseCase,
  }) : _getProductsUseCase = getProductsUseCase,
       _deleteProductUseCase = deleteProductUseCase;

  final RxList<Product> products = <Product>[].obs;
  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;
  final RxBool hasData = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    isLoading.value = true;
    error.value = '';
    hasData.value = false;

    final result = await _getProductsUseCase(const NoParams());

    isLoading.value = false;

    result.fold(
      (failure) {
        error.value = _mapFailureToMessage(failure);
        hasData.value = false;
      },
      (data) {
        products.value = data;
        hasData.value = data.isNotEmpty;
        if (data.isEmpty) {
          error.value = 'No products found';
        }
      },
    );
  }

  Future<void> deleteProduct(int id) async {
    final result = await _deleteProductUseCase(id);

    result.fold(
      (failure) => Get.snackbar('Error', _mapFailureToMessage(failure)),
      (_) {
        products.removeWhere((product) => product.id == id);
        Get.snackbar('Success', 'Product deleted successfully');
      },
    );
  }

  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case NetworkFailure _:
        return 'No internet connection';
      case ServerFailure _:
        return 'Server error. Please try again later.';
      case NotFoundFailure _:
        return 'Product not found';
      default:
        return failure.message;
    }
  }
}
