import 'package:dartz/dartz.dart';

import '../../../core/errors/failures.dart';
import '../../../core/usecases/usecase.dart';
import '../../entities/cart.dart';
import '../../repositories/cart_repository.dart';

class UpdateCartUseCase implements UseCase<Cart, Cart> {
  final CartRepository repository;

  UpdateCartUseCase(this.repository);

  @override
  Future<Either<Failure, Cart>> call(Cart cart) async {
    return await repository.updateCart(cart);
  }
}
