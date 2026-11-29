import '../../core/network/api_client.dart';
import '../../core/network/api_endpoints.dart';
import '../models/product/product.dart';

class ProductRepository {
  ProductRepository(this._api);

  final ApiClient _api;

  Future<List<Product>> getProducts() async {
    final json = await _api.get(ApiEndpoints.products) as List;
    return json
        .map((e) => Product.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<Product> getProduct(int id) async {
    final json = await _api.get(ApiEndpoints.product(id));
    return Product.fromJson(json as Map<String, dynamic>);
  }

  Future<List<String>> getCategories() async {
    final json = await _api.get(ApiEndpoints.categories) as List;
    return json.cast<String>();
  }
}
