import '../../core/network/api_client.dart';
import '../../core/network/api_endpoints.dart';
import '../../core/storage/local_storage.dart';
import '../../core/storage/storage_keys.dart';
import '../models/cart/cart_item/cart_item.dart';
import '../models/product/product.dart';
import '../models/cart/saved_cart/saved_cart.dart';

/// Persists the current cart and the saved carts per user (keyed by
/// username), and syncs saved carts with `/carts`.
class CartRepository {
  CartRepository(this._api)
      : _cart = LocalStorage(StorageKeys.cartBox),
        _savedCarts = LocalStorage(StorageKeys.savedCartsBox);

  final ApiClient _api;
  final LocalStorage _cart;
  final LocalStorage _savedCarts;

  // ----------------------------------------------------------- current cart

  List<CartItem> getCart(String username) =>
      _cart.readJsonList(username).map(CartItem.fromJson).toList();

  Future<void> saveCartItems(String username, List<CartItem> items) =>
      _cart.writeJsonList(username, items.map((e) => e.toJson()).toList());

  // ------------------------------------------------------------ saved carts

  List<SavedCart> getLocalSavedCarts(String username) =>
      _savedCarts.readJsonList(username).map(SavedCart.fromJson).toList();

  /// Submits the cart to the API, then stores it locally.
  Future<SavedCart> saveCart({
    required int userId,
    required String username,
    required List<CartItem> items,
  }) async {
    final now = DateTime.now();
    final response = await _api.post(
      ApiEndpoints.carts,
      data: {
        'userId': userId,
        'date': now.toIso8601String(),
        'products': [
          for (final item in items)
            {'productId': item.product.id, 'quantity': item.quantity},
        ],
      },
    );

    final cart = SavedCart(
      id: (response as Map<String, dynamic>)['id'] as int,
      userId: userId,
      date: now,
      items: items,
    );

    final carts = [cart, ...getLocalSavedCarts(username)];
    await _savedCarts.writeJsonList(
      username,
      carts.map((e) => e.toJson()).toList(),
    );
    return cart;
  }

  Future<void> deleteSavedCart(String username, SavedCart cart) async {
    final carts = getLocalSavedCarts(username)
      ..removeWhere((c) => c.id == cart.id && c.date == cart.date);
    await _savedCarts.writeJsonList(
      username,
      carts.map((e) => e.toJson()).toList(),
    );
  }

  /// Fetches the user's carts from the API and resolves their products
  /// using [products] (the catalogue already loaded by the app).
  Future<List<SavedCart>> getServerCarts(
    int userId,
    List<Product> products,
  ) async {
    final json = await _api.get(ApiEndpoints.userCarts(userId)) as List;
    final byId = {for (final p in products) p.id: p};

    return json.map((raw) {
      final map = raw as Map<String, dynamic>;
      final items = <CartItem>[
        for (final line in (map['products'] as List).cast<Map<String, dynamic>>())
          if (byId[line['productId']] != null)
            CartItem(
              product: byId[line['productId']]!,
              quantity: line['quantity'] as int,
            ),
      ];
      return SavedCart(
        id: map['id'] as int,
        userId: userId,
        date: DateTime.parse(map['date'] as String),
        items: items,
        fromServer: true,
      );
    }).toList();
  }
}
