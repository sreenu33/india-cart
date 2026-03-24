import 'package:get/get.dart';

import '../../../core/errors/failures.dart';
import '../../../domain/entities/cart.dart';
import '../../../domain/usecases/carts/delete_cart_usecase.dart';
import '../../../domain/usecases/carts/get_carts_usecase.dart';
import '../../../core/usecases/usecase.dart';

class CartController extends GetxController {
  final GetCartsUseCase _getCartsUseCase;
  final DeleteCartUseCase _deleteCartUseCase;

  CartController({
    required GetCartsUseCase getCartsUseCase,
    required DeleteCartUseCase deleteCartUseCase,
  }) : _getCartsUseCase = getCartsUseCase,
       _deleteCartUseCase = deleteCartUseCase;

  final RxList<Cart> carts = <Cart>[].obs;
  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;
  final RxBool hasData = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCarts();
  }

  Future<void> fetchCarts() async {
    isLoading.value = true;
    error.value = '';
    hasData.value = false;

    final result = await _getCartsUseCase(const NoParams());

    isLoading.value = false;

    result.fold(
      (failure) {
        error.value = _mapFailureToMessage(failure);
        hasData.value = false;
      },
      (data) {
        carts.value = data;
        hasData.value = data.isNotEmpty;
        if (data.isEmpty) {
          error.value = 'No carts found';
        }
      },
    );
  }

  Future<void> deleteCart(int id) async {
    final result = await _deleteCartUseCase(id);

    result.fold(
      (failure) => Get.snackbar('Error', _mapFailureToMessage(failure)),
      (_) {
        carts.removeWhere((cart) => cart.id == id);
        Get.snackbar('Success', 'Cart deleted successfully');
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
        return 'Cart not found';
      default:
        return failure.message;
    }
  }
}
