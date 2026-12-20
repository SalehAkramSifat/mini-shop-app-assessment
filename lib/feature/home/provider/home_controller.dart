import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_shop_app/core/errors/exceptions.dart';
import 'package:mini_shop_app/core/logging/logger.dart';
import 'package:mini_shop_app/feature/home/data/home_repository.dart';
import 'package:mini_shop_app/feature/home/state/home_screen_state.dart';

class HomeController extends Notifier<HomeState> {
  static const int _pageSize = 10;

  bool _isDisposed = false;

  HomeRepository get _repository => ref.read(homeRepositoryProvider);

  @override
  HomeState build() {
    _isDisposed = false;
    ref.onDispose(() => _isDisposed = true);
    Future.microtask(() => fetchProducts());
    return const HomeState(isLoading: true);
  }

  Future<void> fetchProducts() async {
    if (_isDisposed) return;
    state = state.copyWith(isLoading: true, clearError: true);

    try {
      final result = await _repository.fetchProducts(limit: _pageSize, skip: 0);
      if (_isDisposed) return;
      state = state.copyWith(
        products: result.products,
        total: result.total,
        isLoading: false,
        isLoadingMore: false,
        clearError: true,
      );
    } on AppException catch (e) {
      AppLogger.error('Failed to fetch products', error: e);
      if (_isDisposed) return;
      state = state.copyWith(
        isLoading: false,
        isLoadingMore: false,
        errorMessage: e.message ?? 'Failed to load products.',
      );
    } catch (e, stack) {
      AppLogger.error(
        'Unexpected error fetching products',
        error: e,
        stackTrace: stack,
      );
      if (_isDisposed) return;
      state = state.copyWith(
        isLoading: false,
        isLoadingMore: false,
        errorMessage: 'Something went wrong while loading products.',
      );
    }
  }

  Future<void> loadMoreProducts() async {
    if (_isDisposed ||
        state.isLoading ||
        state.isLoadingMore ||
        !state.hasMore) {
      return;
    }

    state = state.copyWith(isLoadingMore: true, clearError: true);

    try {
      final result = await _repository.fetchProducts(
        limit: _pageSize,
        skip: state.products.length,
      );
      if (_isDisposed) return;
      state = state.copyWith(
        products: [...state.products, ...result.products],
        total: result.total,
        isLoadingMore: false,
      );
    } on AppException catch (e) {
      AppLogger.error('Failed to load more products', error: e);
      if (_isDisposed) return;
      state = state.copyWith(
        isLoadingMore: false,
        errorMessage: e.message ?? 'Failed to load more products.',
      );
    } catch (e, stack) {
      AppLogger.error(
        'Unexpected error loading more products',
        error: e,
        stackTrace: stack,
      );
      if (_isDisposed) return;
      state = state.copyWith(
        isLoadingMore: false,
        errorMessage: 'Failed to load more products.',
      );
    }
  }

  Future<void> refreshProducts() => fetchProducts();
}

final homeControllerProvider = NotifierProvider<HomeController, HomeState>(
  HomeController.new,
);
