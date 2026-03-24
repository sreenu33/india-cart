import 'package:dartz/dartz.dart';
import 'package:fake_store_app/core/constants/storage_keys.dart';
import 'package:fake_store_app/core/errors/exceptions.dart';
import 'package:fake_store_app/core/errors/failures.dart';
import 'package:fake_store_app/data/datasources/auth_remote_datasource.dart';
import 'package:fake_store_app/data/repositories/auth_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MockAuthRemoteDataSource extends Mock implements AuthRemoteDataSource {}

class MockSharedPreferences extends Mock implements SharedPreferences {}

void main() {
  late AuthRepositoryImpl repository;
  late MockAuthRemoteDataSource mockRemoteDataSource;
  late MockSharedPreferences mockPreferences;

  setUp(() {
    mockRemoteDataSource = MockAuthRemoteDataSource();
    mockPreferences = MockSharedPreferences();
    repository = AuthRepositoryImpl(
      remoteDataSource: mockRemoteDataSource,
      preferences: mockPreferences,
    );
  });

  group('login', () {
    const tUsername = 'test_user';
    const tPassword = 'test_pass';
    const tToken = 'test_token';

    test('should return token when login is successful', () async {
      // arrange
      when(
        () => mockRemoteDataSource.login(
          username: any(named: 'username'),
          password: any(named: 'password'),
        ),
      ).thenAnswer((_) async => tToken);
      when(
        () => mockPreferences.setString(any(), any()),
      ).thenAnswer((_) async => true);

      // act
      final result = await repository.login(
        username: tUsername,
        password: tPassword,
      );

      // assert
      expect(result, const Right(tToken));
      verify(
        () => mockRemoteDataSource.login(
          username: tUsername,
          password: tPassword,
        ),
      ).called(1);
      verify(
        () => mockPreferences.setString(StorageKeys.token, tToken),
      ).called(1);
      verify(
        () => mockPreferences.setString(StorageKeys.username, tUsername),
      ).called(1);
    });

    test('should return ServerFailure when server exception occurs', () async {
      // arrange
      when(
        () => mockRemoteDataSource.login(
          username: any(named: 'username'),
          password: any(named: 'password'),
        ),
      ).thenThrow(const ServerException(message: 'Server error'));

      // act
      final result = await repository.login(
        username: tUsername,
        password: tPassword,
      );

      // assert
      expect(result, const Left(ServerFailure(message: 'Server error')));
    });

    test(
      'should return NetworkFailure when network exception occurs',
      () async {
        // arrange
        when(
          () => mockRemoteDataSource.login(
            username: any(named: 'username'),
            password: any(named: 'password'),
          ),
        ).thenThrow(const NetworkException(message: 'No connection'));

        // act
        final result = await repository.login(
          username: tUsername,
          password: tPassword,
        );

        // assert
        expect(result, const Left(NetworkFailure(message: 'No connection')));
      },
    );
  });

  group('logout', () {
    test('should remove token from preferences', () async {
      // arrange
      when(() => mockPreferences.remove(any())).thenAnswer((_) async => true);

      // act
      final result = await repository.logout();

      // assert
      expect(result, const Right(null));
      verify(() => mockPreferences.remove(StorageKeys.token)).called(1);
      verify(() => mockPreferences.remove(StorageKeys.username)).called(1);
      verify(() => mockPreferences.remove(StorageKeys.userId)).called(1);
    });
  });

  group('isLoggedIn', () {
    test('should return true when token exists', () async {
      // arrange
      when(
        () => mockPreferences.getString(StorageKeys.token),
      ).thenReturn('token');

      // act
      final result = await repository.isLoggedIn();

      // assert
      expect(result, const Right(true));
    });

    test('should return false when token is null', () async {
      // arrange
      when(() => mockPreferences.getString(StorageKeys.token)).thenReturn(null);

      // act
      final result = await repository.isLoggedIn();

      // assert
      expect(result, const Right(false));
    });
  });
}
