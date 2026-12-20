import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mini_shop_app/core/constants/app_colors.dart';
import 'package:mini_shop_app/core/extensions/build_context_extensions.dart';
import 'package:mini_shop_app/core/widgets/custom_appbar.dart';
import 'package:mini_shop_app/core/widgets/custom_empty_message.dart';
import 'package:mini_shop_app/feature/home/presentation/widget/home_cart_badge_button.dart';
import 'package:mini_shop_app/feature/home/presentation/widget/home_category_list.dart';
import 'package:mini_shop_app/feature/home/presentation/widget/home_product_card.dart';
import 'package:mini_shop_app/feature/home/presentation/widget/home_search_field.dart';
import 'package:mini_shop_app/feature/navbar/controller/navbar_controller.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  String _searchQuery = '';
  String _selectedCategory = 'All';

  // Temporary preview data until the DummyJSON API & cart state are wired up.
  static const List<String> _categories = [
    'All',
    'Beauty',
    'Fragrances',
    'Furniture',
    'Groceries',
    'Electronics',
  ];

  static const List<_HomePreviewProduct> _previewProducts = [
    _HomePreviewProduct(
      title: 'Essence Mascara Lash Princess',
      category: 'Beauty',
      price: 9.99,
      rating: 4.9,
      discountPercentage: 10,
      thumbnailUrl:
          'https://cdn.dummyjson.com/products/images/beauty/Essence%20Mascara%20Lash%20Princess/thumbnail.png',
    ),
    _HomePreviewProduct(
      title: 'Chanel Coco Noir Eau De',
      category: 'Fragrances',
      price: 129.99,
      rating: 4.7,
      discountPercentage: 18,
      thumbnailUrl:
          'https://cdn.dummyjson.com/products/images/fragrances/Chanel%20Coco%20Noir%20Eau%20De/thumbnail.png',
    ),
    _HomePreviewProduct(
      title: 'Annibale Colombo Sofa',
      category: 'Furniture',
      price: 2499.99,
      rating: 4.5,
      discountPercentage: 12,
      thumbnailUrl:
          'https://cdn.dummyjson.com/products/images/furniture/Annibale%20Colombo%20Sofa/thumbnail.png',
    ),
    _HomePreviewProduct(
      title: 'Fresh Organic Strawberries',
      category: 'Groceries',
      price: 3.99,
      rating: 4.8,
      discountPercentage: 0,
      thumbnailUrl:
          'https://cdn.dummyjson.com/products/images/groceries/Strawberry/thumbnail.png',
    ),
    _HomePreviewProduct(
      title: 'Dior J\'adore Eau De Parfum',
      category: 'Fragrances',
      price: 89.99,
      rating: 4.6,
      discountPercentage: 15,
      thumbnailUrl:
          'https://cdn.dummyjson.com/products/images/fragrances/Dior%20J\'adore/thumbnail.png',
    ),
    _HomePreviewProduct(
      title: 'Wooden Bathroom Sink Mirror',
      category: 'Furniture',
      price: 799.99,
      rating: 4.4,
      discountPercentage: 8,
      thumbnailUrl:
          'https://cdn.dummyjson.com/products/images/furniture/Wooden%20Bathroom%20Sink%20With%20Mirror/thumbnail.png',
    ),
  ];

  List<_HomePreviewProduct> get _filteredProducts {
    final query = _searchQuery.trim().toLowerCase();
    return _previewProducts.where((product) {
      final matchesCategory =
          _selectedCategory == 'All' || product.category == _selectedCategory;
      final matchesQuery =
          query.isEmpty || product.title.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _onRefresh() async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final products = _filteredProducts;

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
        trailingIcon: HomeCartBadgeButton(
          itemCount: 2,
          isDark: isDark,
          onTap: () {
            ref.read(navbarIndexProvider.notifier).setTab(NavbarTab.cart);
          },
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 12.h),
            child: HomeSearchField(
              controller: _searchController,
              query: _searchQuery,
              isDark: isDark,
              onChanged: (value) {
                setState(() => _searchQuery = value);
              },
              onClear: () {
                _searchController.clear();
                setState(() => _searchQuery = '');
              },
            ),
          ),
          HomeCategoryList(
            categories: _categories,
            selectedCategory: _selectedCategory,
            isDark: isDark,
            onSelected: (category) {
              setState(() => _selectedCategory = category);
            },
          ),
          SizedBox(height: 14.h),
          Expanded(
            child: RefreshIndicator(
              color: isDark ? AppColors.primaryDark : AppColors.primaryLight,
              onRefresh: _onRefresh,
              child: products.isEmpty
                  ? CustomEmptyState.search(
                      searchQuery: _searchQuery,
                      onClear: () {
                        _searchController.clear();
                        setState(() {
                          _searchQuery = '';
                          _selectedCategory = 'All';
                        });
                      },
                    )
                  : GridView.builder(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: EdgeInsets.fromLTRB(16.w, 2.h, 16.w, 20.h),
                      itemCount: products.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 12.h,
                        crossAxisSpacing: 12.w,
                        childAspectRatio: 0.68,
                      ),
                      itemBuilder: (context, index) {
                        final product = products[index];
                        return HomeProductCard(
                          title: product.title,
                          thumbnailUrl: product.thumbnailUrl,
                          price: product.price,
                          rating: product.rating,
                          discountPercentage: product.discountPercentage,
                          isDark: isDark,
                          onTap: () {
                            // TODO: Navigate to Product Details screen.
                          },
                        );
                      },
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HomePreviewProduct {
  final String title;
  final String category;
  final double price;
  final double rating;
  final double discountPercentage;
  final String thumbnailUrl;

  const _HomePreviewProduct({
    required this.title,
    required this.category,
    required this.price,
    required this.rating,
    required this.discountPercentage,
    required this.thumbnailUrl,
  });
}
