import 'package:elkood_store/common_imports.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/services/auth_service.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../../data/models/cart/cart_item/cart_item.dart';
import '../../../data/models/product/product.dart';
import '../../../data/models/user/user.dart';
import '../../../data/repositories/cart_repository.dart';
import '../../../shared/widgets/confirm_dialog.dart';

/// The current cart of the logged-in user, persisted locally on every change.
class CartController extends GetxController {
  CartController(this._repository, this._auth);

  final CartRepository _repository;
  final AuthService _auth;

  final items = <CartItem>[].obs;
  final isSaving = false.obs;

  late final User _user = _auth.user.value!;

  int get itemsCount => items.fold(0, (sum, item) => sum + item.quantity);

  double get total => items.fold(0, (sum, item) => sum + item.total);

  @override
  void onInit() {
    super.onInit();
    items.assignAll(_repository.getCart(_user.username));
    ever(items, (_) => _repository.saveCartItems(_user.username, items));
  }

  int _indexOf(Product product) =>
      items.indexWhere((item) => item.product.id == product.id);

  bool contains(Product product) => _indexOf(product) != -1;

  int quantityOf(Product product) {
    final index = _indexOf(product);
    return index == -1 ? 0 : items[index].quantity;
  }

  void addProduct(Product product, {int quantity = 1}) {
    final index = _indexOf(product);
    if (index == -1) {
      items.add(CartItem(product: product, quantity: quantity));
    } else {
      items[index] =
          items[index].copyWith(quantity: items[index].quantity + quantity);
    }
    AppSnackbar.success(appL10n.addedToCart);
  }

  void addAll(List<CartItem> newItems) {
    for (final item in newItems) {
      final index = _indexOf(item.product);
      if (index == -1) {
        items.add(item);
      } else {
        items[index] = items[index]
            .copyWith(quantity: items[index].quantity + item.quantity);
      }
    }
  }

  void increment(Product product) {
    final index = _indexOf(product);
    if (index == -1) return;
    items[index] = items[index].copyWith(quantity: items[index].quantity + 1);
  }

  void decrement(Product product) {
    final index = _indexOf(product);
    if (index == -1) return;
    final item = items[index];
    if (item.quantity > 1) {
      items[index] = item.copyWith(quantity: item.quantity - 1);
    } else {
      removeItem(item);
    }
  }

  /// Removes [item] and offers an undo action.
  void removeItem(CartItem item) {
    final index = items.indexOf(item);
    if (index == -1) return;
    items.removeAt(index);

    final l10n = appL10n;
    Get.closeCurrentSnackbar();
    Get.showSnackbar(
      GetSnackBar(
        message: l10n.removedFromCart,
        borderRadius: 12,
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 3),
        mainButton: TextButton(
          onPressed: () {
            Get.closeCurrentSnackbar();
            items.insert(index.clamp(0, items.length), item);
          },
          child: Text(
            l10n.undo,
            style: const TextStyle(color: AppColors.accent),
          ),
        ),
      ),
    );
  }

  Future<void> clearCart() async {
    final l10n = appL10n;
    final confirmed = await showConfirmDialog(
      title: l10n.clearCart,
      message: l10n.clearCartConfirm,
      confirmLabel: l10n.clearCart,
    );
    if (confirmed) items.clear();
  }

  /// Sends the cart to the API, keeps it in the saved carts and empties it.
  Future<void> saveCart() async {
    if (items.isEmpty) return;
    isSaving.value = true;
    try {
      await _repository.saveCart(
        userId: _user.id,
        username: _user.username,
        items: items.toList(),
      );
      items.clear();
      AppSnackbar.success(appL10n.cartSaved);
    } on ApiException catch (e) {
      AppSnackbar.error(e.localizedMessage(appL10n));
    } finally {
      isSaving.value = false;
    }
  }
}
