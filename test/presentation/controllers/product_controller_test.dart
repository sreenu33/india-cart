import 'package:dartz/dartz.dart';
import 'package:fake_store_app/core/errors/failures.dart';
import 'package:fake_store_app/core/usecases/usecase.dart';
import 'package:fake_store_app/domain/entities/product.dart';
import 'package:fake_store_app/domain/usecases/products/delete_product_usecase.dart';
import 'package:fake_store_app/domain/usecases/products/get_products_usecase.dart';
import 'package:fake_store_app/presentation/controllers/product/product_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockGetProductsUseCase extends Mock implements GetProductsUseCase {}

class MockDeleteProductUseCase extends Mock implements DeleteProductUseCase {}

void main() {
  late ProductController controller;
  late MockGetProductsUseCase mockGetProductsUseCase;
  late MockDeleteProductUseCase mockDeleteProductUseCase;

  setUp(() {
    mockGetProductsUseCase = MockGetProductsUseCase();
    mockDeleteProductUseCase = MockDeleteProductUseCase();

    controller = ProductController(
      getProductsUseCase: mockGetProductsUseCase,
      deleteProductUseCase: mockDeleteProductUseCase,
    );
  });

  tearDown(() {
    controller.dispose();
  });

  const tProducts = [
    Product(
      id: 1,
      title: 'Product 1',
      price: 10.0,
      description: 'Description 1',
      category: 'electronics',
      image: 'https://example.com/1.jpg',
      rating: Rating(rate: 4.0, count: 10),
    ),
    Product(
      id: 2,
      title: 'Product 2',
      price: 20.0,
      description: 'Description 2',
      category: 'clothing',
      image: 'https://example.com/2.jpg',
      rating: Rating(rate: 4.5, count: 20),
    ),
  ];

  group('fetchProducts', () {
    test('should set products when data is loaded successfully', () async {
      // arrange
      when(
        () => mockGetProductsUseCase(const NoParams()),
      ).thenAnswer((_) async => const Right(tProducts));

      // act
      await controller.fetchProducts();

      // assert
      expect(controller.products, tProducts);
      expect(controller.isLoading.value, false);
      expect(controller.hasData.value, true);
      expect(controller.error.value, '');
    });

    test('should set error message when loading fails', () async {
      // arrange
      when(
        () => mockGetProductsUseCase(const NoParams()),
      ).thenAnswer((_) async => const Left(ServerFailure(message: 'Error')));

      // act
      await controller.fetchProducts();

      // assert
      expect(controller.products, []);
      expect(controller.isLoading.value, false);
      expect(controller.hasData.value, false);
      expect(controller.error.value, 'Server error. Please try again later.');
    });

    test('should set network error message when network fails', () async {
      // arrange
      when(() => mockGetProductsUseCase(const NoParams())).thenAnswer(
        (_) async => const Left(NetworkFailure(message: 'No connection')),
      );

      // act
      await controller.fetchProducts();

      // assert
      expect(controller.error.value, 'No internet connection');
    });

    test('should set empty error when products list is empty', () async {
      // arrange
      when(
        () => mockGetProductsUseCase(const NoParams()),
      ).thenAnswer((_) async => const Right([]));

      // act
      await controller.fetchProducts();

      // assert
      expect(controller.products, []);
      expect(controller.hasData.value, false);
      expect(controller.error.value, 'No products found');
    });
  });

  group('deleteProduct', () {
    const tId = 1;

    test(
      'should remove product from list when deletion is successful',
      () async {
        // arrange
        when(
          () => mockGetProductsUseCase(const NoParams()),
        ).thenAnswer((_) async => const Right(tProducts));
        when(
          () => mockDeleteProductUseCase(tId),
        ).thenAnswer((_) async => const Right(null));

        // Load products first
        await controller.fetchProducts();
        expect(controller.products.length, 2);

        // act
        await controller.deleteProduct(tId);

        // assert
        expect(controller.products.length, 1);
        expect(controller.products.first.id, 2);
      },
    );

    test('should not remove product when deletion fails', () async {
      // arrange
      when(
        () => mockGetProductsUseCase(const NoParams()),
      ).thenAnswer((_) async => const Right(tProducts));
      when(
        () => mockDeleteProductUseCase(tId),
      ).thenAnswer((_) async => const Left(ServerFailure(message: 'Error')));

      // Load products first
      await controller.fetchProducts();

      // act
      await controller.deleteProduct(tId);

      // assert
      expect(controller.products.length, 2);
    });
  });
}
