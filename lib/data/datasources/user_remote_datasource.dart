import '../../core/constants/api_constants.dart';
import '../../core/network/dio_client.dart';
import '../models/user_model.dart';

abstract class UserRemoteDataSource {
  Future<List<UserModel>> getUsers();
  Future<UserModel> getUser(int id);
  Future<UserModel> createUser(UserModel user);
  Future<UserModel> updateUser(UserModel user);
  Future<void> deleteUser(int id);
}

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final DioClient _dioClient;

  UserRemoteDataSourceImpl(this._dioClient);

  @override
  Future<List<UserModel>> getUsers() async {
    final response = await _dioClient.get(ApiConstants.users);
    final List<dynamic> data = response.data;
    return data.map((json) => UserModel.fromJson(json)).toList();
  }

  @override
  Future<UserModel> getUser(int id) async {
    final response = await _dioClient.get(ApiConstants.userById(id));
    return UserModel.fromJson(response.data);
  }

  @override
  Future<UserModel> createUser(UserModel user) async {
    final response = await _dioClient.post(
      ApiConstants.users,
      data: user.toJson(),
    );
    return UserModel.fromJson(response.data);
  }

  @override
  Future<UserModel> updateUser(UserModel user) async {
    final response = await _dioClient.put(
      ApiConstants.userById(user.id),
      data: user.toJson(),
    );
    return UserModel.fromJson(response.data);
  }

  @override
  Future<void> deleteUser(int id) async {
    await _dioClient.delete(ApiConstants.userById(id));
  }
}
