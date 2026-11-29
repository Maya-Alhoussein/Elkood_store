import 'package:get/get.dart';

import '../../../core/localization/l10n_extension.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/services/auth_service.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../../core/utils/load_status.dart';
import '../../../data/models/cart/saved_cart/saved_cart.dart';
import '../../../data/models/user/user.dart';
import '../../../data/repositories/cart_repository.dart';
import '../../products/controllers/products_controller.dart';
import 'cart_controller.dart';

/// Lists carts saved on this device plus the user's carts on the server.
class SavedCartsController extends GetxController {
  SavedCartsController(this._repository, this._auth, this._products);

  final CartRepository _repository;
  final AuthService _auth;
  final ProductsController _products;

  final localCarts = <SavedCart>[].obs;
  final serverCarts = <SavedCart>[].obs;
  final serverStatus = LoadStatus.success.obs;

  late final User _user = _auth.user.value!;

  List<SavedCart> get allCarts => [...localCarts, ...serverCarts];

  @override
  void onInit() {
    super.onInit();
    localCarts.assignAll(_repository.getLocalSavedCarts(_user.username));
    fetchServerCarts();
  }

  Future<void> fetchServerCarts() async {
    if (!_auth.isApiSession) return;
    serverStatus.value = LoadStatus.loading;
    try {
      if (_products.products.isEmpty) await _products.fetchProducts();
      serverCarts.assignAll(
        await _repository.getServerCarts(_user.id, _products.products),
      );
      serverStatus.value = LoadStatus.success;
    } on ApiException {
      serverStatus.value = LoadStatus.error;
    }
  }

  Future<void> deleteCart(SavedCart cart) async {
    await _repository.deleteSavedCart(_user.username, cart);
    localCarts.remove(cart);
  }

  void addToCurrentCart(SavedCart cart) {
    Get.find<CartController>().addAll(cart.items);
    AppSnackbar.success(appL10n.loadedIntoCart);
  }
}
