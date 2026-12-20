import 'package:mini_shop_app/feature/home/model/category_model.dart';

class CategoryState {
  final List<CategoryModel> categories;
  final String selectedSlug;
  final bool isLoading;
  final String? errorMessage;

  const CategoryState({
    this.categories = const [CategoryModel.all],
    this.selectedSlug = 'all',
    this.isLoading = false,
    this.errorMessage,
  });

  CategoryState copyWith({
    List<CategoryModel>? categories,
    String? selectedSlug,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return CategoryState(
      categories: categories ?? this.categories,
      selectedSlug: selectedSlug ?? this.selectedSlug,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}
