import 'package:freezed_annotation/freezed_annotation.dart';

import '../cart_item/cart_item.dart';

part 'saved_cart.freezed.dart';
part 'saved_cart.g.dart';

/// A cart that was submitted to `POST /carts` and kept locally.
@freezed
abstract class SavedCart with _$SavedCart {
  const SavedCart._();

  const factory SavedCart({
    required int id,
    required int userId,
    required DateTime date,
    required List<CartItem> items,

    /// `true` for carts fetched from `GET /carts/user/{id}`.
    @Default(false) bool fromServer,
  }) = _SavedCart;

  factory SavedCart.fromJson(Map<String, dynamic> json) =>
      _$SavedCartFromJson(json);

  int get itemsCount => items.fold(0, (sum, item) => sum + item.quantity);

  double get total => items.fold(0, (sum, item) => sum + item.total);
}
