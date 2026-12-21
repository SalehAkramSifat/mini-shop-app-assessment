import 'package:mini_shop_app/feature/home/model/product_model.dart';

class ProductDetailsState {
  final ProductModel? product;
  final bool isLoading;
  final String? errorMessage;

  const ProductDetailsState({
    this.product,
    this.isLoading = false,
    this.errorMessage,
  });

  ProductDetailsState copyWith({
    ProductModel? product,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return ProductDetailsState(
      product: product ?? this.product,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}
