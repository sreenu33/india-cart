import 'package:dartz/dartz.dart';

import '../../../core/errors/failures.dart';
import '../../../core/usecases/usecase.dart';
import '../../entities/cart.dart';
import '../../repositories/cart_repository.dart';

class CreateCartUseCase implements UseCase<Cart, Cart> {
  final CartRepository repository;

  CreateCartUseCase(this.repository);

  @override
  Future<Either<Failure, Cart>> call(Cart cart) async {
    return await repository.createCart(cart);
  }
}
