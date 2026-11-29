import 'package:elkood_store/data/models/cart/cart_item/cart_item.dart';
import 'package:elkood_store/data/models/product/product.dart';
import 'package:elkood_store/data/models/cart/saved_cart/saved_cart.dart';
import 'package:elkood_store/data/models/user/user.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Product', () {
    test('parses the fakestoreapi payload, including int prices', () {
      final product = Product.fromJson({
        'id': 1,
        'title': 'Backpack',
        'price': 109,
        'description': 'desc',
        'category': "men's clothing",
        'image': 'https://img',
        'rating': {'rate': 3.9, 'count': 120},
      });

      expect(product.price, 109.0);
      expect(product.rating.count, 120);
    });
  });

  group('User', () {
    final user = User.fromJson({
      'id': 2,
      'email': 'morrison@gmail.com',
      'username': 'mor_2314',
      'password': '83r5^_',
      'name': {'firstname': 'david', 'lastname': 'morrison'},
      'phone': '1-570-236-7033',
      'address': {
        'geolocation': {'lat': '-37.3159', 'long': '81.1496'},
        'city': 'kilcoole',
        'street': 'Lovers Ln',
        'number': 7267,
        'zipcode': '12926-3874',
      },
      '__v': 0,
    });

    test('exposes full name, initials and address', () {
      expect(user.fullName, 'david morrison');
      expect(user.initials, 'DM');
      expect(user.address.formatted, '7267 Lovers Ln, kilcoole, 12926-3874');
    });

    test('round-trips through JSON', () {
      expect(User.fromJson(user.toJson()), user);
    });
  });

  test('SavedCart totals and JSON round-trip', () {
    const product = Product(id: 1, title: 'A', price: 10.5);
    final cart = SavedCart(
      id: 7,
      userId: 2,
      date: DateTime(2026, 1, 1),
      items: const [
        CartItem(product: product, quantity: 2),
        CartItem(product: product),
      ],
    );

    expect(cart.itemsCount, 3);
    expect(cart.total, 31.5);
    expect(SavedCart.fromJson(cart.toJson()), cart);
  });
}
