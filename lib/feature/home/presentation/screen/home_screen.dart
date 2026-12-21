import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mini_shop_app/core/constants/app_colors.dart';
import 'package:mini_shop_app/core/extensions/build_context_extensions.dart';
import 'package:mini_shop_app/core/widgets/custom_appbar.dart';
import 'package:mini_shop_app/core/widgets/custom_empty_message.dart';
import 'package:mini_shop_app/feature/cart/provider/cart_controller.dart';
import 'package:mini_shop_app/feature/home/model/category_model.dart';
import 'package:mini_shop_app/feature/home/presentation/widget/home_cart_badge_button.dart';
import 'package:mini_shop_app/feature/home/presentation/widget/home_category_list.dart';
import 'package:mini_shop_app/feature/home/presentation/widget/home_category_shimmer.dart';
import 'package:mini_shop_app/feature/home/presentation/widget/home_product_card.dart';
import 'package:mini_shop_app/feature/home/presentation/widget/home_product_shimmer.dart';
import 'package:mini_shop_app/feature/home/presentation/widget/home_search_field.dart';
import 'package:mini_shop_app/feature/home/provider/category_controller.dart';
import 'package:mini_shop_app/feature/home/provider/home_controller.dart';
import 'package:mini_shop_app/feature/home/state/home_screen_state.dart';
import 'package:mini_shop_app/feature/navbar/controller/navbar_controller.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 200) {
      ref.read(homeControllerProvider.notifier).loadMoreProducts();
    }
  }

  void _clearSearchAndResetCategory() {
    _searchController.clear();
    final currentSlug = ref.read(categoryControllerProvider).selectedSlug;
    if (currentSlug != CategoryModel.all.slug) {
      ref
          .read(categoryControllerProvider.notifier)
          .selectCategory(CategoryModel.all.slug);
    } else {
      ref.read(homeControllerProvider.notifier).clearSearch();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;

    ref.listen<HomeState>(homeControllerProvider, (previous, next) {
      if (next.errorMessage != null &&
          next.errorMessage != previous?.errorMessage &&
          next.products.isNotEmpty) {
        context.showErrorSnackBar(next.errorMessage!);
      }
    });

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.backgroundDark
          : AppColors.scaffoldLight,
      appBar: CustomAppbar(
        mode: AppBarMode.textWithTrailing,
        showBackIcon: false,
        centerTitle: false,
        title: 'Mini Shop',
        fontSize: 20.sp,
        fontWeight: FontWeight.w700,
        backgroundColor: isDark
            ? AppColors.backgroundDark
            : AppColors.scaffoldLight,
        titleColor: isDark
            ? AppColors.textPrimaryDark
            : AppColors.textPrimaryLight,
        trailingIcon: Consumer(
          builder: (context, ref, _) {
            final itemCount = ref.watch(
              cartControllerProvider.select((s) => s.totalItemCount),
            );
            return HomeCartBadgeButton(
              itemCount: itemCount,
              isDark: isDark,
              onTap: () {
                ref.read(navbarIndexProvider.notifier).setTab(NavbarTab.cart);
              },
            );
          },
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 12.h),
            child: ValueListenableBuilder<TextEditingValue>(
              valueListenable: _searchController,
              builder: (context, value, _) {
                return HomeSearchField(
                  controller: _searchController,
                  query: value.text,
                  isDark: isDark,
                  onChanged: (text) {
                    ref
                        .read(homeControllerProvider.notifier)
                        .onSearchChanged(text);
                  },
                  onClear: () {
                    _searchController.clear();
                    ref.read(homeControllerProvider.notifier).clearSearch();
                  },
                );
              },
            ),
          ),
          Consumer(
            builder: (context, ref, _) {
              final categoryState = ref.watch(categoryControllerProvider);
              if (categoryState.isLoading) {
                return HomeCategoryShimmer(isDark: isDark);
              }

              return HomeCategoryList(
                categories: categoryState.categories,
                selectedCategorySlug: categoryState.selectedSlug,
                isDark: isDark,
                onSelected: (category) {
                  if (_searchController.text.isNotEmpty) {
                    _searchController.clear();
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
            },
          ),
          SizedBox(height: 14.h),
          Expanded(
            child: Consumer(
              builder: (context, ref, _) {
                final homeState = ref.watch(homeControllerProvider);
                final cartProductIds = ref.watch(
                  cartControllerProvider.select(
                    (s) => s.items.map((item) => item.product.id).toSet(),
                  ),
                );

                return RefreshIndicator(
                  color: isDark
                      ? AppColors.primaryDark
                      : AppColors.primaryLight,
                  onRefresh: () => ref
                      .read(homeControllerProvider.notifier)
                      .refreshProducts(),
                  child: _buildBody(
                    homeState: homeState,
                    cartProductIds: cartProductIds,
                    isDark: isDark,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody({
    required HomeState homeState,
    required Set<int> cartProductIds,
    required bool isDark,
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
        onClear: _clearSearchAndResetCategory,
      );
    }

    return CustomScrollView(
      controller: _scrollController,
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
                child: CircularProgressIndicator(
                  color: isDark
                      ? AppColors.primaryDark
                      : AppColors.primaryLight,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
