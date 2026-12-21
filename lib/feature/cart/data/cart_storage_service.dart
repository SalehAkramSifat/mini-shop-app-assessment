import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_shop_app/core/logging/logger.dart';
import 'package:mini_shop_app/core/storage/local_storage_service.dart';
import 'package:mini_shop_app/feature/cart/model/cart_item_model.dart';

final cartStorageServiceProvider = Provider<CartStorageService>((ref) {
  return CartStorageService(ref.watch(localStorageProvider));
});

/// Handles local persistence for shopping cart items.
class CartStorageService {
  static const String _cartItemsKey = 'cart_items_v1';

  final LocalStorageService _storage;

  const CartStorageService(this._storage);

  Future<List<CartItemModel>> loadCartItems() async {
    try {
      final raw = await _storage.read(_cartItemsKey);
      if (raw == null || raw.trim().isEmpty) return const [];

      final decoded = jsonDecode(raw);
      if (decoded is! List) return const [];

      return decoded
          .whereType<Map<String, dynamic>>()
          .map(CartItemModel.fromJson)
          .where((item) => item.product.id > 0)
          .toList();
    } catch (e, stack) {
      AppLogger.error(
        'Failed to load persisted cart items',
        error: e,
        stackTrace: stack,
      );
      return const [];
    }
  }

  Future<void> saveCartItems(List<CartItemModel> items) async {
    try {
      final encoded = jsonEncode(items.map((item) => item.toJson()).toList());
      await _storage.write(_cartItemsKey, encoded);
    } catch (e, stack) {
      AppLogger.error(
        'Failed to save cart items',
        error: e,
        stackTrace: stack,
      );
    }
  }

  Future<void> clearCartItems() async {
    await _storage.delete(_cartItemsKey);
  }
}
