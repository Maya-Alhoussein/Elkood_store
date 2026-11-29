import 'dart:io';

import 'package:elkood_store/core/network/api_client.dart';
import 'package:elkood_store/core/storage/storage_keys.dart';
import 'package:elkood_store/data/models/cart/cart_item/cart_item.dart';
import 'package:elkood_store/data/models/product/product.dart';
import 'package:elkood_store/data/repositories/cart_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';

void main() {
  late Directory dir;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('hive_test');
    Hive.init(dir.path);
    await Hive.openBox<String>(StorageKeys.cartBox);
    await Hive.openBox<String>(StorageKeys.savedCartsBox);
  });

  tearDown(() async {
    await Hive.deleteFromDisk();
    await dir.delete(recursive: true);
  });

  test('current cart is persisted per user', () async {
    final repo = CartRepository(ApiClient());
    const item = CartItem(
      product: Product(id: 3, title: 'Jacket', price: 55.99),
      quantity: 2,
    );

    await repo.saveCartItems('alice', [item]);

    expect(repo.getCart('alice'), [item]);
    expect(repo.getCart('bob'), isEmpty);
  });
}
