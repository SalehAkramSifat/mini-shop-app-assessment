import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_shop_app/core/errors/exceptions.dart';
import 'package:mini_shop_app/core/logging/logger.dart';
import 'package:mini_shop_app/feature/home/data/home_repository.dart';
import 'package:mini_shop_app/feature/home/model/category_model.dart';
import 'package:mini_shop_app/feature/home/state/category_state.dart';

class CategoryController extends Notifier<CategoryState> {
  bool _isDisposed = false;

  HomeRepository get _repository => ref.read(homeRepositoryProvider);

  @override
  CategoryState build() {
    _isDisposed = false;
    ref.onDispose(() => _isDisposed = true);
    Future.microtask(() => fetchCategories());
    return const CategoryState(isLoading: true);
  }

  Future<void> fetchCategories() async {
    if (_isDisposed) return;
    state = state.copyWith(isLoading: true, clearError: true);

    try {
      final fetched = await _repository.fetchCategories();
      if (_isDisposed) return;
      state = state.copyWith(
        categories: [CategoryModel.all, ...fetched],
        isLoading: false,
        clearError: true,
      );
    } on AppException catch (e) {
      AppLogger.error('Failed to fetch categories', error: e);
      if (_isDisposed) return;
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.message ?? 'Failed to load categories.',
      );
    } catch (e, stack) {
      AppLogger.error(
        'Unexpected error fetching categories',
        error: e,
        stackTrace: stack,
      );
      if (_isDisposed) return;
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Failed to load categories.',
      );
    }
  }

  void selectCategory(String slug) {
    if (_isDisposed || slug == state.selectedSlug) return;
    state = state.copyWith(selectedSlug: slug);
  }
}

final categoryControllerProvider =
    NotifierProvider<CategoryController, CategoryState>(CategoryController.new);
