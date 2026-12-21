import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mini_shop_app/core/constants/app_colors.dart';
import 'package:mini_shop_app/core/extensions/build_context_extensions.dart';
import 'package:mini_shop_app/core/widgets/custom_empty_message.dart';
import 'package:mini_shop_app/feature/cart/provider/cart_controller.dart';
import 'package:mini_shop_app/feature/home/presentation/widget/home_product_card.dart';
import 'package:mini_shop_app/feature/home/presentation/widget/home_product_shimmer.dart';
import 'package:mini_shop_app/feature/home/provider/home_controller.dart';
import 'package:mini_shop_app/feature/home/state/home_screen_state.dart';

/// Product grid section handling pull-to-refresh, loading shimmer, errors,
/// empty search results, pagination, and cart/details interactions.
class HomeProductsSection extends ConsumerWidget {
  final ScrollController scrollController;
  final VoidCallback onClearSearch;

  const HomeProductsSection({
    super.key,
    required this.scrollController,
    required this.onClearSearch,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = context.isDarkMode;
    final homeState = ref.watch(homeControllerProvider);
    final cartProductIds = ref.watch(
      cartControllerProvider.select(
        (s) => s.items.map((item) => item.product.id).toSet(),
      ),
    );
    final loaderColor = isDark ? AppColors.primaryDark : AppColors.primaryLight;

    return RefreshIndicator(
      color: loaderColor,
      onRefresh: () =>
          ref.read(homeControllerProvider.notifier).refreshProducts(),
      child: _buildContent(
        context: context,
        ref: ref,
        homeState: homeState,
        cartProductIds: cartProductIds,
        isDark: isDark,
        loaderColor: loaderColor,
      ),
    );
  }

  Widget _buildContent({
    required BuildContext context,
    required WidgetRef ref,
    required HomeState homeState,
    required Set<int> cartProductIds,
    required bool isDark,
    required Color loaderColor,
  }) {
    if (homeState.isLoading) {
      return HomeProductGridShimmer(isDark: isDark);
    }

    if (homeState.errorMessage != null && homeState.products.isEmpty) {
      return CustomEmptyState.error(
        errorMessage: homeState.errorMessage,
        onRetry: () =>
            ref.read(homeControllerProvider.notifier).refreshProducts(),
      );
    }

    if (homeState.products.isEmpty) {
      return CustomEmptyState.search(
        searchQuery: homeState.searchQuery,
        onClear: onClearSearch,
      );
    }

    return CustomScrollView(
      controller: scrollController,
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverPadding(
          padding: EdgeInsets.fromLTRB(16.w, 2.h, 16.w, 20.h),
          sliver: SliverGrid(
            delegate: SliverChildBuilderDelegate((context, index) {
              final product = homeState.products[index];
              final isInCart = cartProductIds.contains(product.id);

              return HomeProductCard(
                productId: product.id,
                title: product.title,
                thumbnailUrl: product.thumbnail,
                price: product.price,
                rating: product.rating,
                discountPercentage: product.discountPercentage,
                isFavorite: isInCart,
                isDark: isDark,
                onFavoriteTap: () {
                  final cartController = ref.read(
                    cartControllerProvider.notifier,
                  );
                  if (isInCart) {
                    cartController.removeItem(product.id);
                    context.showSuccessSnackBar(
                      '${product.title} removed from cart',
                    );
                  } else {
                    cartController.addToCart(product);
                    context.showSuccessSnackBar(
                      '${product.title} added to cart',
                    );
                  }
                },
                onTap: () {
                  context.pushNamed(
                    'productDetails',
                    pathParameters: {'id': '${product.id}'},
                    extra: product,
                  );
                },
              );
            }, childCount: homeState.products.length),
            gridDelegate: buildHomeProductGridDelegate(context),
          ),
        ),
        if (homeState.isLoadingMore)
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.only(bottom: 20.h),
              child: Center(
                child: CircularProgressIndicator(color: loaderColor),
              ),
            ),
          ),
      ],
    );
  }
}
