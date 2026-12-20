import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_shop_app/core/errors/exceptions.dart';
import 'package:mini_shop_app/core/logging/logger.dart';
import 'package:mini_shop_app/feature/home/data/home_repository.dart';
import 'package:mini_shop_app/feature/home/model/category_model.dart';
import 'package:mini_shop_app/feature/home/model/product_model.dart';
import 'package:mini_shop_app/feature/home/provider/category_controller.dart';
import 'package:mini_shop_app/feature/home/state/home_screen_state.dart';

class HomeController extends Notifier<HomeState> {
  static const int _pageSize = 10;
  static const Duration _searchDebounceDuration = Duration(milliseconds: 400);

  bool _isDisposed = false;
  bool _suppressCategoryResetFetch = false;
  int _activeRequestId = 0;
  Timer? _searchDebounce;
  CancelToken? _activeCancelToken;

  HomeRepository get _repository => ref.read(homeRepositoryProvider);

  @override
  HomeState build() {
    _isDisposed = false;
    _suppressCategoryResetFetch = false;
    final requestId = ++_activeRequestId;

    ref.listen<String>(
      categoryControllerProvider.select((s) => s.selectedSlug),
      (previous, next) {
        if (previous == next) return;
        if (_suppressCategoryResetFetch) {
          _suppressCategoryResetFetch = false;
          return;
        }
        _searchDebounce?.cancel();
        state = state.copyWith(searchQuery: '');
        fetchProducts();
      },
    );

    ref.onDispose(() {
      _isDisposed = true;
      _searchDebounce?.cancel();
      _activeCancelToken?.cancel();
    });

    Future.microtask(
      () => _fetchInitialProducts(
        categorySlug: ref.read(categoryControllerProvider).selectedSlug,
        searchQuery: '',
        requestId: requestId,
      ),
    );
    return const HomeState(isLoading: true);
  }

  /// Debounces search input by 400ms before calling `/products/search?q=`.
  void onSearchChanged(String rawQuery) {
    _searchDebounce?.cancel();
    final normalized = rawQuery.trim();

    _searchDebounce = Timer(_searchDebounceDuration, () {
      if (_isDisposed) return;
      _applySearch(normalized);
    });
  }

  /// Clears any active search query immediately without waiting for debounce.
  Future<void> clearSearch() async {
    _searchDebounce?.cancel();
    if (_isDisposed || state.searchQuery.isEmpty) return;
    state = state.copyWith(searchQuery: '');
    await fetchProducts();
  }

  Future<void> _applySearch(String query) async {
    if (_isDisposed) return;
    if (query == state.searchQuery && state.errorMessage == null) return;

    if (query.isNotEmpty &&
        ref.read(categoryControllerProvider).selectedSlug !=
            CategoryModel.all.slug) {
      _suppressCategoryResetFetch = true;
      ref
          .read(categoryControllerProvider.notifier)
          .selectCategory(CategoryModel.all.slug);
    }

    state = state.copyWith(searchQuery: query);
    await fetchProducts();
  }

  Future<void> _fetchInitialProducts({
    required String categorySlug,
    required String searchQuery,
    required int requestId,
  }) async {
    if (_isDisposed || requestId != _activeRequestId) return;

    _activeCancelToken?.cancel();
    final cancelToken = CancelToken();
    _activeCancelToken = cancelToken;

    try {
      final result = await _loadPage(
        skip: 0,
        categorySlug: categorySlug,
        searchQuery: searchQuery,
        cancelToken: cancelToken,
      );
      if (_isDisposed || requestId != _activeRequestId) return;
      state = state.copyWith(
        products: result.products,
        total: result.total,
        isLoading: false,
        isLoadingMore: false,
        clearError: true,
      );
    } on AppException catch (e) {
      if (e.identifier == 'CANCELLED') return;
      AppLogger.error('Failed to fetch products', error: e);
      if (_isDisposed || requestId != _activeRequestId) return;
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
      if (_isDisposed || requestId != _activeRequestId) return;
      state = state.copyWith(
        isLoading: false,
        isLoadingMore: false,
        errorMessage: 'Something went wrong while loading products.',
      );
    }
  }

  Future<void> fetchProducts() async {
    if (_isDisposed) return;
    final requestId = ++_activeRequestId;
    final categorySlug = ref.read(categoryControllerProvider).selectedSlug;

    state = state.copyWith(
      isLoading: true,
      isLoadingMore: false,
      clearError: true,
    );

    await _fetchInitialProducts(
      categorySlug: categorySlug,
      searchQuery: state.searchQuery,
      requestId: requestId,
    );
  }

  Future<void> loadMoreProducts() async {
    if (_isDisposed ||
        state.isLoading ||
        state.isLoadingMore ||
        !state.hasMore) {
      return;
    }

    final requestId = _activeRequestId;
    final categorySlug = ref.read(categoryControllerProvider).selectedSlug;
    final searchQuery = state.searchQuery;
    state = state.copyWith(isLoadingMore: true, clearError: true);

    try {
      final result = await _loadPage(
        skip: state.products.length,
        categorySlug: categorySlug,
        searchQuery: searchQuery,
      );
      if (_isDisposed || requestId != _activeRequestId) return;
      state = state.copyWith(
        products: [...state.products, ...result.products],
        total: result.total,
        isLoadingMore: false,
      );
    } on AppException catch (e) {
      if (e.identifier == 'CANCELLED') return;
      AppLogger.error('Failed to load more products', error: e);
      if (_isDisposed || requestId != _activeRequestId) return;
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
      if (_isDisposed || requestId != _activeRequestId) return;
      state = state.copyWith(
        isLoadingMore: false,
        errorMessage: 'Failed to load more products.',
      );
    }
  }

  Future<ProductsResponseModel> _loadPage({
    required int skip,
    required String categorySlug,
    required String searchQuery,
    CancelToken? cancelToken,
  }) {
    if (searchQuery.trim().isNotEmpty) {
      return _repository.searchProducts(
        query: searchQuery.trim(),
        limit: _pageSize,
        skip: skip,
        cancelToken: cancelToken,
      );
    }
    if (categorySlug == CategoryModel.all.slug) {
      return _repository.fetchProducts(
        limit: _pageSize,
        skip: skip,
        cancelToken: cancelToken,
      );
    }
    return _repository.fetchProductsByCategory(
      slug: categorySlug,
      limit: _pageSize,
      skip: skip,
      cancelToken: cancelToken,
    );
  }

  Future<void> refreshProducts() async {
    await Future.wait([
      ref.read(categoryControllerProvider.notifier).fetchCategories(),
      fetchProducts(),
    ]);
  }
}

final homeControllerProvider = NotifierProvider<HomeController, HomeState>(
  HomeController.new,
);
