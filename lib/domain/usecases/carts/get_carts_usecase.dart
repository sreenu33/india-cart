import 'package:dartz/dartz.dart';

import '../../../core/errors/failures.dart';
import '../../../core/usecases/usecase.dart';
import '../../entities/cart.dart';
import '../../repositories/cart_repository.dart';

class GetCartsUseCase implements UseCase<List<Cart>, NoParams> {
  final CartRepository repository;

  GetCartsUseCase(this.repository);

  @override
  Future<Either<Failure, List<Cart>>> call(NoParams params) async {
    return await repository.getCarts();
  }
}
