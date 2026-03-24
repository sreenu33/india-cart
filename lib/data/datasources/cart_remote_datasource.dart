import '../../core/constants/api_constants.dart';
import '../../core/network/dio_client.dart';
import '../models/cart_model.dart';

abstract class CartRemoteDataSource {
  Future<List<CartModel>> getCarts();
  Future<CartModel> getCart(int id);
  Future<CartModel> createCart(CartModel cart);
  Future<CartModel> updateCart(CartModel cart);
  Future<void> deleteCart(int id);
}

class CartRemoteDataSourceImpl implements CartRemoteDataSource {
  final DioClient _dioClient;

  CartRemoteDataSourceImpl(this._dioClient);

  @override
  Future<List<CartModel>> getCarts() async {
    final response = await _dioClient.get(ApiConstants.carts);
    final List<dynamic> data = response.data;
    return data.map((json) => CartModel.fromJson(json)).toList();
  }

  @override
  Future<CartModel> getCart(int id) async {
    final response = await _dioClient.get(ApiConstants.cartById(id));
    return CartModel.fromJson(response.data);
  }

  @override
  Future<CartModel> createCart(CartModel cart) async {
    final response = await _dioClient.post(
      ApiConstants.carts,
      data: cart.toJson(),
    );
    return CartModel.fromJson(response.data);
  }

  @override
  Future<CartModel> updateCart(CartModel cart) async {
    final response = await _dioClient.put(
      ApiConstants.cartById(cart.id),
      data: cart.toJson(),
    );
    return CartModel.fromJson(response.data);
  }

  @override
  Future<void> deleteCart(int id) async {
    await _dioClient.delete(ApiConstants.cartById(id));
  }
}
