import '../../core/constants/api_constants.dart';
import '../../core/network/dio_client.dart';

abstract class AuthRemoteDataSource {
  Future<String> login({required String username, required String password});
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final DioClient _dioClient;

  AuthRemoteDataSourceImpl(this._dioClient);

  @override
  Future<String> login({
    required String username,
    required String password,
  }) async {
    final response = await _dioClient.post(
      ApiConstants.login,
      data: {'username': username, 'password': password},
    );

    return response.data['token'] as String;
  }
}
