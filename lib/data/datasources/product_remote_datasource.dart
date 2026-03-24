import '../../core/constants/api_constants.dart';
import '../../core/network/dio_client.dart';
import '../models/product_model.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> getProducts();
  Future<ProductModel> getProduct(int id);
  Future<ProductModel> createProduct(ProductModel product);
  Future<ProductModel> updateProduct(ProductModel product);
  Future<void> deleteProduct(int id);
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final DioClient _dioClient;

  ProductRemoteDataSourceImpl(this._dioClient);

  @override
  Future<List<ProductModel>> getProducts() async {
    final response = await _dioClient.get(ApiConstants.products);
    final List<dynamic> data = response.data;
    return data.map((json) => ProductModel.fromJson(json)).toList();
  }

  @override
  Future<ProductModel> getProduct(int id) async {
    final response = await _dioClient.get(ApiConstants.productById(id));
    return ProductModel.fromJson(response.data);
  }

  @override
  Future<ProductModel> createProduct(ProductModel product) async {
    final response = await _dioClient.post(
      ApiConstants.products,
      data: product.toJson(),
    );
    return ProductModel.fromJson(response.data);
  }

  @override
  Future<ProductModel> updateProduct(ProductModel product) async {
    final response = await _dioClient.put(
      ApiConstants.productById(product.id),
      data: product.toJson(),
    );
    return ProductModel.fromJson(response.data);
  }

  @override
  Future<void> deleteProduct(int id) async {
    await _dioClient.delete(ApiConstants.productById(id));
  }
}
