import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_shop_app/core/errors/exceptions.dart';
import 'package:mini_shop_app/core/logging/logger.dart';
import 'package:mini_shop_app/feature/home/data/home_repository.dart';
import 'package:mini_shop_app/feature/home/state/product_details_state.dart';

/// Manages fetching full details for a single product via `/products/{id}`.
class ProductDetailsController extends Notifier<ProductDetailsState> {
  final int productId;

  ProductDetailsController(this.productId);

  bool _isDisposed = false;
  CancelToken? _cancelToken;

  HomeRepository get _repository => ref.read(homeRepositoryProvider);

  @override
  ProductDetailsState build() {
    _isDisposed = false;
    ref.onDispose(() {
      _isDisposed = true;
      _cancelToken?.cancel();
    });
    Future.microtask(() => fetchProductDetails());
    return const ProductDetailsState(isLoading: true);
  }

  Future<void> fetchProductDetails() async {
    if (_isDisposed) return;

    _cancelToken?.cancel();
    final cancelToken = CancelToken();
    _cancelToken = cancelToken;

    state = state.copyWith(isLoading: true, clearError: true);

    try {
      final product = await _repository.fetchProductDetails(
        id: productId,
        cancelToken: cancelToken,
      );
      if (_isDisposed) return;
      state = state.copyWith(
        product: product,
        isLoading: false,
        clearError: true,
      );
    } on AppException catch (e) {
      if (e.identifier == 'CANCELLED') return;
      AppLogger.error('Failed to fetch product details', error: e);
      if (_isDisposed) return;
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.message ?? 'Failed to load product details.',
      );
    } catch (e, stack) {
      AppLogger.error(
        'Unexpected error fetching product details',
        error: e,
        stackTrace: stack,
      );
      if (_isDisposed) return;
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Something went wrong while loading product details.',
      );
    }
  }
}

final productDetailsControllerProvider = NotifierProvider.autoDispose
    .family<ProductDetailsController, ProductDetailsState, int>(
      ProductDetailsController.new,
    );
