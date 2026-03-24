import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants/api_constants.dart';
import '../constants/storage_keys.dart';
import '../errors/exceptions.dart';

class DioClient {
  late Dio _dio;
  final SharedPreferences _preferences;
  final Connectivity _connectivity;

  DioClient({
    required SharedPreferences preferences,
    required Connectivity connectivity,
  })  : _preferences = preferences,
        _connectivity = connectivity {
    _initDio();
  }

  void _initDio() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        sendTimeout: const Duration(seconds: 30),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    _dio.interceptors.addAll([
      _authInterceptor(),
      _logInterceptor(),
      _errorInterceptor(),
    ]);
  }

  Interceptor _authInterceptor() {
    return InterceptorsWrapper(
      onRequest: (options, handler) {
        final token = _preferences.getString(StorageKeys.token);
        if (token != null && token.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        return handler.next(options);
      },
    );
  }

  Interceptor _logInterceptor() {
    return LogInterceptor(
      request: true,
      requestHeader: true,
      requestBody: true,
      responseHeader: true,
      responseBody: true,
      error: true,
    );
  }

  Interceptor _errorInterceptor() {
    return InterceptorsWrapper(
      onError: (DioException error, handler) {
        switch (error.type) {
          case DioExceptionType.connectionTimeout:
          case DioExceptionType.sendTimeout:
          case DioExceptionType.receiveTimeout:
            throw const NetworkException(
              message: 'Connection timeout. Please try again.',
            );
          case DioExceptionType.badResponse:
            _handleHttpError(error.response);
            break;
          case DioExceptionType.connectionError:
            throw const NetworkException(message: 'No internet connection.');
          default:
            throw ServerException(
              message: error.message ?? 'An unexpected error occurred',
            );
        }
        return handler.next(error);
      },
    );
  }

  void _handleHttpError(Response? response) {
    if (response == null) {
      throw const ServerException(message: 'Unknown error occurred');
    }

    final statusCode = response.statusCode ?? 0;
    final message = _getErrorMessage(response);

    switch (statusCode) {
      case 400:
        throw BadRequestException(message: message, statusCode: statusCode);
      case 401:
      case 403:
        throw UnauthorizedException(message: message);
      case 404:
        throw NotFoundException(message: message);
      case 500:
      case 502:
      case 503:
        throw ServerException(
          message: 'Server error. Please try again later.',
          statusCode: statusCode,
        );
      default:
        throw ServerException(message: message, statusCode: statusCode);
    }
  }

  String _getErrorMessage(Response response) {
    try {
      final data = response.data;
      if (data is Map<String, dynamic>) {
        return data['message'] ?? data['error'] ?? 'Something went wrong';
      }
      return 'Something went wrong';
    } catch (e) {
      return 'Something went wrong';
    }
  }

  Future<bool> _isConnected() async {
    final List<ConnectivityResult> result = await _connectivity.checkConnectivity();
    return !result.contains(ConnectivityResult.none);
  }

  Future<Response> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    if (!await _isConnected()) {
      throw const NetworkException(message: 'No internet connection');
    }

    try {
      return await _dio.get(
        path,
        queryParameters: queryParameters,
        options: options,
      );
    } on AppException {
      rethrow;
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<Response> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    if (!await _isConnected()) {
      throw const NetworkException(message: 'No internet connection');
    }

    try {
      return await _dio.post(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
    } on AppException {
      rethrow;
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<Response> put(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    if (!await _isConnected()) {
      throw const NetworkException(message: 'No internet connection');
    }

    try {
      return await _dio.put(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
    } on AppException {
      rethrow;
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<Response> delete(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    if (!await _isConnected()) {
      throw const NetworkException(message: 'No internet connection');
    }

    try {
      return await _dio.delete(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
    } on AppException {
      rethrow;
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Dio get dio => _dio;
}
