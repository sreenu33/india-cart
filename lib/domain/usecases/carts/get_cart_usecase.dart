import 'package:dartz/dartz.dart';

import '../../../core/errors/failures.dart';
import '../../../core/usecases/usecase.dart';
import '../../entities/cart.dart';
import '../../repositories/cart_repository.dart';

class GetCartUseCase implements UseCase<Cart, int> {
  final CartRepository repository;

  GetCartUseCase(this.repository);

  @override
  Future<Either<Failure, Cart>> call(int id) async {
    return await repository.getCart(id);
  }
}
