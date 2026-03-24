import 'package:dartz/dartz.dart';

import '../../core/errors/failures.dart';
import '../entities/cart.dart';

abstract class CartRepository {
  Future<Either<Failure, List<Cart>>> getCarts();

  Future<Either<Failure, Cart>> getCart(int id);

  Future<Either<Failure, Cart>> createCart(Cart cart);

  Future<Either<Failure, Cart>> updateCart(Cart cart);

  Future<Either<Failure, void>> deleteCart(int id);
}
