import 'package:mini_shop_app/feature/home/model/product_model.dart';

/// Represents a single line item inside the local shopping cart.
class CartItemModel {
  final ProductModel product;
  final int quantity;
  final bool isSelected;

  const CartItemModel({
    required this.product,
    this.quantity = 1,
    this.isSelected = true,
  });

  double get unitPrice => product.discountedPrice;

  double get lineTotal => unitPrice * quantity;

  CartItemModel copyWith({
    ProductModel? product,
    int? quantity,
    bool? isSelected,
  }) {
    return CartItemModel(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
      isSelected: isSelected ?? this.isSelected,
    );
  }

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    final rawProduct = json['product'];
    return CartItemModel(
      product: rawProduct is Map<String, dynamic>
          ? ProductModel.fromJson(rawProduct)
          : const ProductModel(
              id: 0,
              title: '',
              description: '',
              category: '',
              price: 0,
              discountPercentage: 0,
              rating: 0,
              stock: 0,
              images: [],
              thumbnail: '',
            ),
      quantity: ((json['quantity'] as num?)?.toInt() ?? 1).clamp(1, 999),
      isSelected: json['isSelected'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'product': product.toJson(),
      'quantity': quantity,
      'isSelected': isSelected,
    };
  }
}
