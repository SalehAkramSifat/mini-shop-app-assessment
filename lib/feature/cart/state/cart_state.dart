import 'package:mini_shop_app/feature/cart/model/cart_item_model.dart';

class CartState {
  static const double deliveryCharge = 5.0;

  final List<CartItemModel> items;
  final bool isLoading;

  const CartState({this.items = const [], this.isLoading = false});

  bool get isEmpty => items.isEmpty;

  int get totalItemCount =>
      items.fold(0, (sum, item) => sum + item.quantity);

  List<CartItemModel> get selectedItems =>
      items.where((item) => item.isSelected).toList();

  int get selectedItemCount => selectedItems.length;

  int get selectedTotalQuantity =>
      selectedItems.fold(0, (sum, item) => sum + item.quantity);

  bool get areAllSelected =>
      items.isNotEmpty && items.every((item) => item.isSelected);

  double get selectedSubtotal =>
      selectedItems.fold(0.0, (sum, item) => sum + item.lineTotal);

  double get effectiveDeliveryCharge =>
      selectedItemCount > 0 ? deliveryCharge : 0.0;

  double get selectedTotalWithDelivery =>
      selectedSubtotal + effectiveDeliveryCharge;

  double get grandTotal =>
      items.fold(0.0, (sum, item) => sum + item.lineTotal);

  bool containsProduct(int productId) =>
      items.any((item) => item.product.id == productId);

  CartState copyWith({List<CartItemModel>? items, bool? isLoading}) {
    return CartState(
      items: items ?? this.items,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
