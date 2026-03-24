import 'package:dartz/dartz.dart';

import '../../core/errors/exceptions.dart';
import '../../core/errors/failures.dart';
import '../../domain/entities/cart.dart';
import '../../domain/repositories/cart_repository.dart';
import '../datasources/cart_remote_datasource.dart';
import '../models/cart_model.dart';

class CartRepositoryImpl implements CartRepository {
  final CartRemoteDataSource remoteDataSource;

  CartRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<Cart>>> getCarts() async {
    try {
      final carts = await remoteDataSource.getCarts();
      return Right(carts);
    } on AppException catch (e) {
      return Left(_mapExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, Cart>> getCart(int id) async {
    try {
      final cart = await remoteDataSource.getCart(id);
      return Right(cart);
    } on AppException catch (e) {
      return Left(_mapExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, Cart>> createCart(Cart cart) async {
    try {
      final cartModel = CartModel.fromEntity(cart);
      final createdCart = await remoteDataSource.createCart(cartModel);
      return Right(createdCart);
    } on AppException catch (e) {
      return Left(_mapExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, Cart>> updateCart(Cart cart) async {
    try {
      final cartModel = CartModel.fromEntity(cart);
      final updatedCart = await remoteDataSource.updateCart(cartModel);
      return Right(updatedCart);
    } on AppException catch (e) {
      return Left(_mapExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteCart(int id) async {
    try {
      await remoteDataSource.deleteCart(id);
      return const Right(null);
    } on AppException catch (e) {
      return Left(_mapExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  Failure _mapExceptionToFailure(AppException exception) {
    switch (exception.runtimeType) {
      case ServerException _:
        return ServerFailure(message: exception.message);
      case NetworkException _:
        return NetworkFailure(message: exception.message);
      case UnauthorizedException _:
        return UnauthorizedFailure(message: exception.message);
      case NotFoundException _:
        return NotFoundFailure(message: exception.message);
      case BadRequestException _:
        return BadRequestFailure(message: exception.message);
      default:
        return ServerFailure(message: exception.message);
    }
  }
}
