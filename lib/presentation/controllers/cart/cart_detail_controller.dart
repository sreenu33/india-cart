import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/errors/failures.dart';
import '../../../domain/entities/cart.dart';
import '../../../domain/usecases/carts/create_cart_usecase.dart';
import '../../../domain/usecases/carts/get_cart_usecase.dart';
import '../../../domain/usecases/carts/update_cart_usecase.dart';

class CartDetailController extends GetxController {
  final GetCartUseCase _getCartUseCase;
  final CreateCartUseCase _createCartUseCase;
  final UpdateCartUseCase _updateCartUseCase;

  CartDetailController({
    required GetCartUseCase getCartUseCase,
    required CreateCartUseCase createCartUseCase,
    required UpdateCartUseCase updateCartUseCase,
  }) : _getCartUseCase = getCartUseCase,
       _createCartUseCase = createCartUseCase,
       _updateCartUseCase = updateCartUseCase;

  final Rx<Cart?> cart = Rx<Cart?>(null);
  final RxList<CartItem> cartItems = <CartItem>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isSaving = false.obs;
  final RxString error = ''.obs;

  final TextEditingController userIdController = TextEditingController();

  @override
  void onClose() {
    userIdController.dispose();
    super.onClose();
  }

  Future<void> loadCart(int id) async {
    isLoading.value = true;
    error.value = '';

    final result = await _getCartUseCase(id);

    isLoading.value = false;

    result.fold((failure) => error.value = _mapFailureToMessage(failure), (
      data,
    ) {
      cart.value = data;
      userIdController.text = data.userId.toString();
      cartItems.value = List.from(data.products);
    });
  }

  void addCartItem() {
    cartItems.add(const CartItem(productId: 0, quantity: 1));
    cartItems.refresh();
  }

  void removeCartItem(int index) {
    if (index >= 0 && index < cartItems.length) {
      cartItems.removeAt(index);
      cartItems.refresh();
    }
  }

  void updateCartItem(int index, CartItem item) {
    if (index >= 0 && index < cartItems.length) {
      cartItems[index] = item;
      cartItems.refresh();
    }
  }

  Future<void> saveCart({int? id}) async {
    if (!_validateInputs()) return;

    isSaving.value = true;

    final newCart = Cart(
      id: id ?? 0,
      userId: int.tryParse(userIdController.text.trim()) ?? 0,
      date: cart.value?.date ?? DateTime.now(),
      products: cartItems.toList(),
    );

    final result = id == null
        ? await _createCartUseCase(newCart)
        : await _updateCartUseCase(newCart);

    isSaving.value = false;

    result.fold(
      (failure) => Get.snackbar('Error', _mapFailureToMessage(failure)),
      (savedCart) {
        Get.snackbar(
          'Success',
          id == null
              ? 'Cart created successfully'
              : 'Cart updated successfully',
        );
        // Force refresh the cart list by calling the parent controller
        if (id != null) {
          // Notify that an update occurred
          Get.back(result: true);
        } else {
          Get.back(result: true);
        }
      },
    );
  }

  bool _validateInputs() {
    if (userIdController.text.trim().isEmpty) {
      Get.snackbar('Error', 'User ID is required');
      return false;
    }
    if (cartItems.isEmpty) {
      Get.snackbar('Error', 'At least one product is required');
      return false;
    }
    for (var i = 0; i < cartItems.length; i++) {
      if (cartItems[i].productId == 0 || cartItems[i].quantity == 0) {
        Get.snackbar('Error', 'Invalid product or quantity at item ${i + 1}');
        return false;
      }
    }
    return true;
  }

  void clearControllers() {
    userIdController.clear();
    cartItems.clear();
    cart.value = null;
    error.value = '';
  }

  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case NetworkFailure _:
        return 'No internet connection';
      case ServerFailure _:
        return 'Server error. Please try again later.';
      default:
        return failure.message;
    }
  }
}
