import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mini_shop_app/feature/cart/model/cart_item_model.dart';
import 'package:mini_shop_app/feature/cart/provider/cart_controller.dart';
import 'package:mini_shop_app/feature/cart/state/cart_state.dart';
import 'package:mini_shop_app/feature/home/model/product_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

ProductModel _buildProduct({
  required int id,
  required String title,
  required double price,
  double discountPercentage = 0,
  int stock = 10,
}) {
  return ProductModel(
    id: id,
    title: title,
    description: 'Description for $title',
    category: 'beauty',
    price: price,
    discountPercentage: discountPercentage,
    rating: 4.5,
    stock: stock,
    images: const [],
    thumbnail: '',
  );
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('CartItemModel & CartState calculations', () {
    test(r'calculates discounted lineTotal, subtotal, and $5 delivery total', () {
      final p1 = _buildProduct(
        id: 1,
        title: 'Item A',
        price: 100.0,
        discountPercentage: 20.0,
      ); // discounted = 80.0
      final p2 = _buildProduct(
        id: 2,
        title: 'Item B',
        price: 25.0,
        discountPercentage: 0.0,
      );

      final item1 = CartItemModel(product: p1, quantity: 2, isSelected: true);
      final item2 = CartItemModel(product: p2, quantity: 1, isSelected: false);

      final state = CartState(items: [item1, item2]);

      expect(item1.unitPrice, closeTo(80.0, 0.001));
      expect(item1.lineTotal, closeTo(160.0, 0.001));
      expect(state.totalItemCount, 3);
      expect(state.selectedItemCount, 1);
      expect(state.selectedSubtotal, closeTo(160.0, 0.001));
      expect(state.effectiveDeliveryCharge, 5.0);
      expect(state.selectedTotalWithDelivery, closeTo(165.0, 0.001));
      expect(state.grandTotal, closeTo(185.0, 0.001));
    });

    test('delivery charge is 0 when no items are selected', () {
      final p1 = _buildProduct(id: 1, title: 'Item A', price: 40.0);
      final state = CartState(
        items: [CartItemModel(product: p1, quantity: 1, isSelected: false)],
      );

      expect(state.selectedSubtotal, 0.0);
      expect(state.effectiveDeliveryCharge, 0.0);
      expect(state.selectedTotalWithDelivery, 0.0);
    });
  });

  group('CartController actions', () {
    test('prevents duplicate entries, respects stock, and updates totals', () async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      // Allow initial async restore to complete.
      container.read(cartControllerProvider);
      await Future<void>.delayed(Duration.zero);

      final notifier = container.read(cartControllerProvider.notifier);
      final product = _buildProduct(
        id: 10,
        title: 'Phone',
        price: 50.0,
        stock: 2,
      );

      notifier.addToCart(product);
      notifier.addToCart(product);
      notifier.addToCart(product); // Should cap at stock = 2

      var state = container.read(cartControllerProvider);
      expect(state.items.length, 1);
      expect(state.items.first.quantity, 2);
      expect(state.selectedSubtotal, closeTo(100.0, 0.001));
      expect(state.selectedTotalWithDelivery, closeTo(105.0, 0.001));

      notifier.decrementQuantity(10);
      state = container.read(cartControllerProvider);
      expect(state.items.first.quantity, 1);

      notifier.toggleItemSelection(10);
      state = container.read(cartControllerProvider);
      expect(state.selectedItemCount, 0);

      notifier.clearCart();
      state = container.read(cartControllerProvider);
      expect(state.isEmpty, isTrue);
    });
  });
}
