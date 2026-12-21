import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_shop_app/core/extensions/build_context_extensions.dart';
import 'package:mini_shop_app/feature/home/presentation/widget/home_category_list.dart';
import 'package:mini_shop_app/feature/home/presentation/widget/home_category_shimmer.dart';
import 'package:mini_shop_app/feature/home/provider/category_controller.dart';
import 'package:mini_shop_app/feature/home/provider/home_controller.dart';

/// Connects [HomeCategoryList] and [HomeCategoryShimmer] to [categoryControllerProvider].
class HomeCategorySection extends ConsumerWidget {
  final TextEditingController searchController;

  const HomeCategorySection({super.key, required this.searchController});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = context.isDarkMode;
    final categoryState = ref.watch(categoryControllerProvider);

    if (categoryState.isLoading) {
      return HomeCategoryShimmer(isDark: isDark);
    }

    return HomeCategoryList(
      categories: categoryState.categories,
      selectedCategorySlug: categoryState.selectedSlug,
      isDark: isDark,
      onSelected: (category) {
        if (searchController.text.isNotEmpty) {
          searchController.clear();
        }
        if (category.slug == categoryState.selectedSlug &&
            ref.read(homeControllerProvider).isSearching) {
          ref.read(homeControllerProvider.notifier).clearSearch();
          return;
        }
        ref
            .read(categoryControllerProvider.notifier)
            .selectCategory(category.slug);
      },
    );
  }
}
