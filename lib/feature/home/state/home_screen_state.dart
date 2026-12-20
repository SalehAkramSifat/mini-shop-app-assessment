import 'package:mini_shop_app/feature/home/model/product_model.dart';

class HomeState {
  final List<ProductModel> products;
  final String searchQuery;
  final int total;
  final bool isLoading;
  final bool isLoadingMore;
  final String? errorMessage;

  const HomeState({
    this.products = const [],
    this.searchQuery = '',
    this.total = 0,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.errorMessage,
  });

  bool get hasMore => products.length < total;
  bool get isSearching => searchQuery.trim().isNotEmpty;

  HomeState copyWith({
    List<ProductModel>? products,
    String? searchQuery,
    int? total,
    bool? isLoading,
    bool? isLoadingMore,
    String? errorMessage,
    bool clearError = false,
  }) {
    return HomeState(
      products: products ?? this.products,
      searchQuery: searchQuery ?? this.searchQuery,
      total: total ?? this.total,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}
