import 'package:dartz/dartz.dart';
import 'package:fake_store_app/core/errors/failures.dart';
import 'package:fake_store_app/core/usecases/usecase.dart';
import 'package:fake_store_app/domain/usecases/auth/login_usecase.dart';
import 'package:fake_store_app/domain/usecases/auth/logout_usecase.dart';
import 'package:fake_store_app/presentation/controllers/auth/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';

class MockLoginUseCase extends Mock implements LoginUseCase {}

class MockLogoutUseCase extends Mock implements LogoutUseCase {}

class MockTextEditingController extends Mock implements TextEditingController {
  @override
  String get text => '';

  @override
  set text(String value) {}

  @override
  void dispose() {}
}

void main() {
  late AuthController controller;
  late MockLoginUseCase mockLoginUseCase;
  late MockLogoutUseCase mockLogoutUseCase;

  setUp(() {
    mockLoginUseCase = MockLoginUseCase();
    mockLogoutUseCase = MockLogoutUseCase();

    controller = AuthController(
      loginUseCase: mockLoginUseCase,
      logoutUseCase: mockLogoutUseCase,
    );
  });

  tearDown(() {
    controller.dispose();
  });

  group('login', () {
    const tUsername = 'test_user';
    const tPassword = 'test_pass';
    const tToken = 'test_token';

    test('should update state to success when login is successful', () async {
      // arrange
      when(
        () => mockLoginUseCase(any()),
      ).thenAnswer((_) async => const Right(tToken));

      // act
      await controller.login();

      // assert
      expect(controller.isLoading.value, false);
      expect(controller.error.value, '');
    });

    test('should set error message when login fails', () async {
      // arrange
      when(
        () => mockLoginUseCase(any()),
      ).thenAnswer((_) async => const Left(ServerFailure(message: 'Error')));

      // act
      await controller.login();

      // assert
      expect(controller.isLoading.value, false);
      expect(controller.error.value, 'Error');
    });

    test('should set network error message when network failure', () async {
      // arrange
      when(() => mockLoginUseCase(any())).thenAnswer(
        (_) async => const Left(NetworkFailure(message: 'No connection')),
      );

      // act
      await controller.login();

      // assert
      expect(controller.error.value, 'No internet connection');
    });

    test('should set unauthorized error message when unauthorized', () async {
      // arrange
      when(() => mockLoginUseCase(any())).thenAnswer(
        (_) async =>
            const Left(UnauthorizedFailure(message: 'Invalid credentials')),
      );

      // act
      await controller.login();

      // assert
      expect(controller.error.value, 'Invalid username or password');
    });
  });

  group('logout', () {
    test('should call logout usecase', () async {
      // arrange
      when(
        () => mockLogoutUseCase(any()),
      ).thenAnswer((_) async => const Right(null));

      // act
      await controller.logout();

      // assert
      verify(() => mockLogoutUseCase(const NoParams())).called(1);
    });
  });

  group('validators', () {
    test('validateUsername should return error for empty string', () {
      // act
      final result = controller.validateUsername('');

      // assert
      expect(result, 'Username is required');
    });

    test('validateUsername should return null for valid username', () {
      // act
      final result = controller.validateUsername('valid_user');

      // assert
      expect(result, null);
    });

    test('validatePassword should return error for empty string', () {
      // act
      final result = controller.validatePassword('');

      // assert
      expect(result, 'Password is required');
    });

    test('validatePassword should return error for short password', () {
      // act
      final result = controller.validatePassword('ab');

      // assert
      expect(result, 'Password must be at least 3 characters');
    });

    test('validatePassword should return null for valid password', () {
      // act
      final result = controller.validatePassword('valid_password');

      // assert
      expect(result, null);
    });
  });
}
