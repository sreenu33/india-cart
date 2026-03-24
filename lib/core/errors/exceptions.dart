import 'package:equatable/equatable.dart';

abstract class AppException extends Equatable implements Exception {
  final String message;
  final int? statusCode;

  const AppException({required this.message, this.statusCode});

  @override
  List<Object?> get props => [message, statusCode];
}

class ServerException extends AppException {
  const ServerException({required super.message, super.statusCode});
}

class CacheException extends AppException {
  const CacheException({required super.message}) : super(statusCode: null);
}

class NetworkException extends AppException {
  const NetworkException({required super.message}) : super(statusCode: null);
}

class UnauthorizedException extends AppException {
  const UnauthorizedException({required super.message})
    : super(statusCode: 401);
}

class NotFoundException extends AppException {
  const NotFoundException({required super.message}) : super(statusCode: 404);
}

class BadRequestException extends AppException {
  const BadRequestException({required super.message, super.statusCode});
}
