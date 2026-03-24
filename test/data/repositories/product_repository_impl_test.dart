import 'package:dartz/dartz.dart';
import 'package:fake_store_app/core/errors/exceptions.dart';
import 'package:fake_store_app/core/errors/failures.dart';
import 'package:fake_store_app/data/datasources/product_remote_datasource.dart';
import 'package:fake_store_app/data/models/product_model.dart';
import 'package:fake_store_app/data/repositories/product_repository_impl.dart';
import 'package:fake_store_app/domain/entities/product.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockProductRemoteDataSource extends Mock
    implements ProductRemoteDataSource {}

void main() {
  late ProductRepositoryImpl repository;
  late MockProductRemoteDataSource mockRemoteDataSource;

  setUp(() {
    mockRemoteDataSource = MockProductRemoteDataSource();
    repository = ProductRepositoryImpl(mockRemoteDataSource);
  });

  const tProductModel = ProductModel(
    id: 1,
    title: 'Test Product',
    price: 99.99,
    description: 'Test Description',
    category: 'electronics',
    image: 'https://example.com/image.jpg',
    rating: RatingModel(rate: 4.5, count: 100),
  );

  const tProduct = Product(
    id: 1,
    title: 'Test Product',
    price: 99.99,
    description: 'Test Description',
    category: 'electronics',
    image: 'https://example.com/image.jpg',
    rating: Rating(rate: 4.5, count: 100),
  );

  group('getProducts', () {
    test('should return list of products when successful', () async {
      // arrange
      when(
        () => mockRemoteDataSource.getProducts(),
      ).thenAnswer((_) async => [tProductModel]);

      // act
      final result = await repository.getProducts();

      // assert
      expect(result.isRight(), true);
      result.fold(
        (l) => fail('should return right'),
        (r) => expect(r, [tProduct]),
      );
    });

    test('should return ServerFailure when server exception occurs', () async {
      // arrange
      when(
        () => mockRemoteDataSource.getProducts(),
      ).thenThrow(const ServerException(message: 'Server error'));

      // act
      final result = await repository.getProducts();

      // assert
      expect(result, const Left(ServerFailure(message: 'Server error')));
    });
  });

  group('getProduct', () {
    const tId = 1;

    test('should return product when successful', () async {
      // arrange
      when(
        () => mockRemoteDataSource.getProduct(any()),
      ).thenAnswer((_) async => tProductModel);

      // act
      final result = await repository.getProduct(tId);

      // assert
      expect(result, const Right(tProduct));
      verify(() => mockRemoteDataSource.getProduct(tId)).called(1);
    });

    test('should return NotFoundFailure when product not found', () async {
      // arrange
      when(
        () => mockRemoteDataSource.getProduct(any()),
      ).thenThrow(const NotFoundException(message: 'Product not found'));

      // act
      final result = await repository.getProduct(tId);

      // assert
      expect(result, const Left(NotFoundFailure(message: 'Product not found')));
    });
  });

  group('createProduct', () {
    test('should create and return product when successful', () async {
      // arrange
      when(
        () => mockRemoteDataSource.createProduct(any()),
      ).thenAnswer((_) async => tProductModel);

      // act
      final result = await repository.createProduct(tProduct);

      // assert
      expect(result, const Right(tProduct));
    });
  });

  group('updateProduct', () {
    test('should update and return product when successful', () async {
      // arrange
      when(
        () => mockRemoteDataSource.updateProduct(any()),
      ).thenAnswer((_) async => tProductModel);

      // act
      final result = await repository.updateProduct(tProduct);

      // assert
      expect(result, const Right(tProduct));
    });
  });

  group('deleteProduct', () {
    const tId = 1;

    test('should delete product when successful', () async {
      // arrange
      when(
        () => mockRemoteDataSource.deleteProduct(any()),
      ).thenAnswer((_) async {});

      // act
      final result = await repository.deleteProduct(tId);

      // assert
      expect(result, const Right(null));
      verify(() => mockRemoteDataSource.deleteProduct(tId)).called(1);
    });
  });
}
