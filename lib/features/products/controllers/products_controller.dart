import 'package:get/get.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/utils/load_status.dart';
import '../../../data/models/product/product.dart';
import '../../../data/repositories/product_repository.dart';

class ProductsController extends GetxController {
  ProductsController(this._repository);

  final ProductRepository _repository;

  final status = LoadStatus.loading.obs;
  /// Last load error; translated in the view so it follows language changes.
  final error = Rxn<ApiException>();

  final products = <Product>[].obs;
  final categories = <String>[].obs;
  final filteredProducts = <Product>[].obs;

  /// Empty string means "all categories".
  final selectedCategory = ''.obs;
  final _query = ''.obs;

  bool get isSearching => _query.value.trim().isNotEmpty;

  @override
  void onInit() {
    super.onInit();
    debounce(_query, (_) => _applyFilters(),
        time: const Duration(milliseconds: 300));
    ever(selectedCategory, (_) => _applyFilters());
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    if (products.isEmpty) status.value = LoadStatus.loading;
    try {
      final results = await Future.wait([
        _repository.getProducts(),
        _repository.getCategories(),
      ]);
      products.assignAll(results[0] as List<Product>);
      categories.assignAll(results[1] as List<String>);
      _applyFilters();
      status.value = LoadStatus.success;
    } on ApiException catch (e) {
      error.value = e;
      if (products.isEmpty) status.value = LoadStatus.error;
    }
  }

  void search(String query) => _query.value = query;

  void selectCategory(String category) => selectedCategory.value = category;

  void _applyFilters() {
    final query = _query.value.trim().toLowerCase();
    final category = selectedCategory.value;

    filteredProducts.assignAll(
      products.where((p) {
        final matchesCategory = category.isEmpty || p.category == category;
        final matchesQuery = query.isEmpty ||
            p.title.toLowerCase().contains(query) ||
            p.category.toLowerCase().contains(query);
        return matchesCategory && matchesQuery;
      }),
    );
  }
}
