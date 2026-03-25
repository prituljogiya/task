import '../core/network/api_client.dart';
import '../models/product.dart';
import '../models/product_details_model.dart';
import 'base_repository.dart';

abstract class ProductRepository {
  Future<ProductDataModel> fetchProducts(Map<String, dynamic> queryParams);
  Future<ProductDetailsModel> getProductDetails(int id);
}

class ProductRepositoryImpl extends BaseRepository implements ProductRepository {
  ProductRepositoryImpl(this._apiClient);

  final ApiClient _apiClient;

  @override
  Future<ProductDataModel> fetchProducts(Map<String, dynamic> queryParams) async {
    var responseModel = ProductDataModel.getDefaultModel();
    try {
      final json = await _apiClient.get(
        '/products',
        queryParameters: queryParams,
      );
      responseModel = ProductDataModel.fromJson(json);
      return responseModel;
    } catch (e) {
      responseModel.message = mapErrorMessage(e);
      return responseModel;
    }
  }

  @override
  Future<ProductDetailsModel> getProductDetails(int id) async {
    var responseModel = ProductDetailsModel.getDefaultModel();
    try {
      final json = await _apiClient.get('/products/$id');
      responseModel = ProductDetailsModel.fromJson(json);
      return responseModel;
    } catch (e) {
      responseModel.message = mapErrorMessage(e);
      return responseModel;
    }
  }
}
