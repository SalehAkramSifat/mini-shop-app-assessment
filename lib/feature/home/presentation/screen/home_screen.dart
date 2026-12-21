import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mini_shop_app/core/constants/app_colors.dart';
import 'package:mini_shop_app/core/extensions/build_context_extensions.dart';
import 'package:mini_shop_app/core/widgets/custom_appbar.dart';
import 'package:mini_shop_app/core/widgets/custom_textformfield.dart';
import 'package:mini_shop_app/feature/home/model/category_model.dart';
import 'package:mini_shop_app/feature/home/presentation/widget/home_cart_badge_button.dart';
import 'package:mini_shop_app/feature/home/presentation/widget/home_category_section.dart';
import 'package:mini_shop_app/feature/home/presentation/widget/home_products_section.dart';
import 'package:mini_shop_app/feature/home/provider/category_controller.dart';
import 'package:mini_shop_app/feature/home/provider/home_controller.dart';
import 'package:mini_shop_app/feature/home/state/home_screen_state.dart';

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
    final bgColor = isDark ? AppColors.backgroundDark : AppColors.scaffoldLight;

    ref.listen<HomeState>(homeControllerProvider, (previous, next) {
      if (next.errorMessage != null &&
          next.errorMessage != previous?.errorMessage &&
          next.products.isNotEmpty) {
        context.showErrorSnackBar(next.errorMessage!);
      }
    });

    return Scaffold(
      backgroundColor: bgColor,
      appBar: CustomAppbar(
        mode: AppBarMode.textWithTrailing,
        showBackIcon: false,
        centerTitle: false,
        title: 'Mini Shop',
        fontSize: 20.sp,
        fontWeight: FontWeight.w700,
        backgroundColor: bgColor,
        titleColor: isDark
            ? AppColors.textPrimaryDark
            : AppColors.textPrimaryLight,
        trailingIcon: const HomeCartBadgeButton(),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 12.h),
            child: CustomTextFormField(
              controller: _searchController,
              hintText: 'Search products...',
              textInputAction: TextInputAction.search,
              showClearButton: true,
              prefixIcon: const Icon(Icons.search_rounded),
              onClear: () =>
                  ref.read(homeControllerProvider.notifier).clearSearch(),
              onChanged: (text) => ref
                  .read(homeControllerProvider.notifier)
                  .onSearchChanged(text),
            ),
          ),
          HomeCategorySection(searchController: _searchController),
          SizedBox(height: 14.h),
          Expanded(
            child: HomeProductsSection(
              scrollController: _scrollController,
              onClearSearch: _clearSearchAndResetCategory,
            ),
          ),
        ],
      ),
    );
  }
}
