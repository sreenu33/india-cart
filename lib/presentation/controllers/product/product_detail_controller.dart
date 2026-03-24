import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/errors/failures.dart';
import '../../../domain/entities/product.dart';
import '../../../domain/usecases/products/create_product_usecase.dart';
import '../../../domain/usecases/products/get_product_usecase.dart';
import '../../../domain/usecases/products/update_product_usecase.dart';

class ProductDetailController extends GetxController {
  final GetProductUseCase _getProductUseCase;
  final CreateProductUseCase _createProductUseCase;
  final UpdateProductUseCase _updateProductUseCase;

  ProductDetailController({
    required GetProductUseCase getProductUseCase,
    required CreateProductUseCase createProductUseCase,
    required UpdateProductUseCase updateProductUseCase,
  }) : _getProductUseCase = getProductUseCase,
       _createProductUseCase = createProductUseCase,
       _updateProductUseCase = updateProductUseCase;

  final Rx<Product?> product = Rx<Product?>(null);
  final RxBool isLoading = false.obs;
  final RxBool isSaving = false.obs;
  final RxString error = ''.obs;

  final TextEditingController titleController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController categoryController = TextEditingController();
  final TextEditingController imageController = TextEditingController();

  @override
  void onClose() {
    titleController.dispose();
    priceController.dispose();
    descriptionController.dispose();
    categoryController.dispose();
    imageController.dispose();
    super.onClose();
  }

  Future<void> loadProduct(int id) async {
    isLoading.value = true;
    error.value = '';

    final result = await _getProductUseCase(id);

    isLoading.value = false;

    result.fold((failure) => error.value = _mapFailureToMessage(failure), (
      data,
    ) {
      product.value = data;
      _populateControllers(data);
    });
  }

  void _populateControllers(Product data) {
    titleController.text = data.title;
    priceController.text = data.price.toString();
    descriptionController.text = data.description;
    categoryController.text = data.category;
    imageController.text = data.image;
  }

  Future<void> saveProduct({int? id}) async {
    if (!_validateInputs()) return;

    isSaving.value = true;

    final newProduct = Product(
      id: id ?? 0,
      title: titleController.text.trim(),
      price: double.tryParse(priceController.text.trim()) ?? 0.0,
      description: descriptionController.text.trim(),
      category: categoryController.text.trim(),
      image: imageController.text.trim(),
      rating: product.value?.rating ?? const Rating(rate: 0, count: 0),
    );

    final result = id == null
        ? await _createProductUseCase(newProduct)
        : await _updateProductUseCase(newProduct);

    isSaving.value = false;

    result.fold(
      (failure) => Get.snackbar('Error', _mapFailureToMessage(failure)),
      (savedProduct) {
        Get.snackbar(
          'Success',
          id == null
              ? 'Product created successfully'
              : 'Product updated successfully',
        );
        Get.back(result: true);
      },
    );
  }

  bool _validateInputs() {
    if (titleController.text.trim().isEmpty) {
      Get.snackbar('Error', 'Title is required');
      return false;
    }
    if (priceController.text.trim().isEmpty) {
      Get.snackbar('Error', 'Price is required');
      return false;
    }
    return true;
  }

  void clearControllers() {
    titleController.clear();
    priceController.clear();
    descriptionController.clear();
    categoryController.clear();
    imageController.clear();
    product.value = null;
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
