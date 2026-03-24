import 'package:dartz/dartz.dart';

import '../../core/errors/failures.dart';

abstract class AuthRepository {
  Future<Either<Failure, String>> login({
    required String username,
    required String password,
  });

  Future<Either<Failure, void>> logout();

  Future<Either<Failure, bool>> isLoggedIn();

  Future<Either<Failure, String?>> getToken();
}
