import 'package:dartz/dartz.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/storage_keys.dart';
import '../../core/errors/exceptions.dart';
import '../../core/errors/failures.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final SharedPreferences preferences;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.preferences,
  });

  @override
  Future<Either<Failure, String>> login({
    required String username,
    required String password,
  }) async {
    try {
      final token = await remoteDataSource.login(
        username: username,
        password: password,
      );

      await preferences.setString(StorageKeys.token, token);
      await preferences.setString(StorageKeys.username, username);

      return Right(token);
    } on AppException catch (e) {
      return Left(_mapExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await preferences.remove(StorageKeys.token);
      await preferences.remove(StorageKeys.username);
      await preferences.remove(StorageKeys.userId);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> isLoggedIn() async {
    try {
      final token = preferences.getString(StorageKeys.token);
      return Right(token != null && token.isNotEmpty);
    } catch (e) {
      return Left(CacheFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, String?>> getToken() async {
    try {
      final token = preferences.getString(StorageKeys.token);
      return Right(token);
    } catch (e) {
      return Left(CacheFailure(message: e.toString()));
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
      case BadRequestException _:
        return BadRequestFailure(message: exception.message);
      default:
        return ServerFailure(message: exception.message);
    }
  }
}
