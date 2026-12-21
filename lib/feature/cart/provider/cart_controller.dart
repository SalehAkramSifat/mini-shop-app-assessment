import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_shop_app/feature/cart/data/cart_storage_service.dart';
import 'package:mini_shop_app/feature/cart/model/cart_item_model.dart';
import 'package:mini_shop_app/feature/cart/state/cart_state.dart';
import 'package:mini_shop_app/feature/home/model/product_model.dart';

/// Manages cart items, selection, quantity updates, and local persistence.
class CartController extends Notifier<CartState> {
  bool _isDisposed = false;

  CartStorageService get _storage => ref.read(cartStorageServiceProvider);

  @override
  CartState build() {
    _isDisposed = false;
    ref.onDispose(() => _isDisposed = true);
    Future.microtask(() => _restoreCart());
    return const CartState(isLoading: true);
  }

  Future<void> _restoreCart() async {
    final saved = await _storage.loadCartItems();
    if (_isDisposed) return;
    // Preserve any items added while initial storage read was in flight.
    if (state.items.isNotEmpty) {
      state = state.copyWith(isLoading: false);
      return;
    }
    state = state.copyWith(items: saved, isLoading: false);
  }

  void addToCart(ProductModel product) {
    final existingIndex = state.items.indexWhere(
      (item) => item.product.id == product.id,
    );

    if (existingIndex != -1) {
      final existing = state.items[existingIndex];
      final maxStock = existing.product.stock > 0 ? existing.product.stock : 999;
      final nextQty = (existing.quantity + 1).clamp(1, maxStock);

      final updated = [...state.items];
      updated[existingIndex] = existing.copyWith(
        quantity: nextQty,
        isSelected: true,
      );
      _commit(updated);
      return;
    }

    final updated = [
      ...state.items,
      CartItemModel(product: product, quantity: 1, isSelected: true),
    ];
    _commit(updated);
  }

  void incrementQuantity(int productId) {
    final updated = state.items.map((item) {
      if (item.product.id != productId) return item;
      final maxStock = item.product.stock > 0 ? item.product.stock : 999;
      if (item.quantity >= maxStock) return item;
      return item.copyWith(quantity: item.quantity + 1);
    }).toList();

    _commit(updated);
  }

  void decrementQuantity(int productId) {
    final updated = state.items.map((item) {
      if (item.product.id != productId || item.quantity <= 1) return item;
      return item.copyWith(quantity: item.quantity - 1);
    }).toList();

    _commit(updated);
  }

  void toggleItemSelection(int productId) {
    final updated = state.items.map((item) {
      if (item.product.id != productId) return item;
      return item.copyWith(isSelected: !item.isSelected);
    }).toList();

    _commit(updated);
  }

  void toggleSelectAll() {
    final nextSelected = !state.areAllSelected;
    final updated = state.items
        .map((item) => item.copyWith(isSelected: nextSelected))
        .toList();

    _commit(updated);
  }

  void removeItem(int productId) {
    final updated = state.items
        .where((item) => item.product.id != productId)
        .toList();
    _commit(updated);
  }

  void removeSelectedItems() {
    final updated = state.items.where((item) => !item.isSelected).toList();
    _commit(updated);
  }

  void clearCart() {
    _commit(const []);
  }

  void _commit(List<CartItemModel> updatedItems) {
    state = state.copyWith(items: updatedItems, isLoading: false);
    _storage.saveCartItems(updatedItems);
  }
}

final cartControllerProvider = NotifierProvider<CartController, CartState>(
  CartController.new,
);
