import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mini_shop_app/core/constants/app_colors.dart';
import 'package:mini_shop_app/core/extensions/build_context_extensions.dart';
import 'package:mini_shop_app/core/widgets/custom_appbar.dart';
import 'package:mini_shop_app/core/widgets/custom_button.dart';
import 'package:mini_shop_app/core/widgets/custom_empty_message.dart';
import 'package:mini_shop_app/core/widgets/custom_text.dart';
import 'package:mini_shop_app/feature/cart/provider/cart_controller.dart';
import 'package:mini_shop_app/feature/home/model/product_model.dart';
import 'package:mini_shop_app/feature/home/presentation/widget/product_image_gallery.dart';
import 'package:mini_shop_app/feature/home/presentation/widget/product_info_highlights.dart';
import 'package:mini_shop_app/feature/home/provider/product_details_controller.dart';
import 'package:mini_shop_app/feature/home/state/product_details_state.dart';

class ProductDetailsScreen extends ConsumerWidget {
  final int productId;
  final ProductModel? initialProduct;

  const ProductDetailsScreen({
    super.key,
    required this.productId,
    this.initialProduct,
  });

  String _formatCategory(String raw) {
    if (raw.trim().isEmpty) return '';
    return raw
        .split('-')
        .map(
          (part) => part.isEmpty
              ? ''
              : '${part[0].toUpperCase()}${part.substring(1)}',
        )
        .join(' ');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = context.isDarkMode;
    final state = ref.watch(productDetailsControllerProvider(productId));
    final product = state.product ?? initialProduct;

    ref.listen<ProductDetailsState>(
      productDetailsControllerProvider(productId),
      (previous, next) {
        if (next.errorMessage != null &&
            next.errorMessage != previous?.errorMessage &&
            product != null) {
          context.showErrorSnackBar(next.errorMessage!);
        }
      },
    );

    final bgColor = isDark ? AppColors.backgroundDark : AppColors.scaffoldLight;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: CustomAppbar(
        mode: AppBarMode.textWithBack,
        title: 'Product Details',
        backgroundColor: bgColor,
        titleColor: isDark
            ? AppColors.textPrimaryDark
            : AppColors.textPrimaryLight,
        backIconColor: isDark
            ? AppColors.textPrimaryDark
            : AppColors.textPrimaryLight,
      ),
      body: _buildBody(
        context: context,
        ref: ref,
        state: state,
        product: product,
        isDark: isDark,
      ),
      bottomNavigationBar: product == null
          ? null
          : _buildBottomBar(
              context: context,
              ref: ref,
              product: product,
              isDark: isDark,
            ),
    );
  }

  Widget _buildBody({
    required BuildContext context,
    required WidgetRef ref,
    required ProductDetailsState state,
    required ProductModel? product,
    required bool isDark,
  }) {
    if (state.isLoading && product == null) {
      return Center(
        child: CircularProgressIndicator(
          color: isDark ? AppColors.primaryDark : AppColors.primaryLight,
        ),
      );
    }

    if (state.errorMessage != null && product == null) {
      return RefreshIndicator(
        color: isDark ? AppColors.primaryDark : AppColors.primaryLight,
        onRefresh: () => ref
            .read(productDetailsControllerProvider(productId).notifier)
            .fetchProductDetails(),
        child: CustomEmptyState.error(
          errorMessage: state.errorMessage,
          onRetry: () => ref
              .read(productDetailsControllerProvider(productId).notifier)
              .fetchProductDetails(),
        ),
      );
    }

    if (product == null) {
      return const CustomEmptyState();
    }

    final titleColor = isDark
        ? AppColors.textPrimaryDark
        : AppColors.textPrimaryLight;
    final secondaryColor = isDark
        ? AppColors.secondaryDark
        : AppColors.secondaryLight;
    final primaryColor = isDark
        ? AppColors.primaryDark
        : AppColors.primaryLight;
    final softPrimaryBg = isDark
        ? AppColors.primarySoftDark
        : AppColors.primarySoftLight;
    final inStock = product.stock > 0;
    final hasDiscount = product.discountPercentage > 0;
    final formattedCategory = _formatCategory(product.category);
    final brand = product.brand?.trim() ?? '';

    return RefreshIndicator(
      color: primaryColor,
      onRefresh: () => ref
          .read(productDetailsControllerProvider(productId).notifier)
          .fetchProductDetails(),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.only(top: 8.h, bottom: 24.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Consumer(
              builder: (context, ref, _) {
                final isInCart = ref.watch(
                  cartControllerProvider.select(
                    (s) => s.containsProduct(product.id),
                  ),
                );
                return ProductImageGallery(
                  productId: product.id,
                  images: product.galleryImages,
                  discountPercentage: product.discountPercentage,
                  isInCart: isInCart,
                  isDark: isDark,
                  onCartTap: () {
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
                );
              },
            ),
            if (state.isLoading)
              Padding(
                padding: EdgeInsets.only(top: 10.h, left: 16.w, right: 16.w),
                child: LinearProgressIndicator(
                  minHeight: 2.h,
                  color: primaryColor,
                  backgroundColor: isDark
                      ? AppColors.borderDark
                      : AppColors.borderLight,
                ),
              ),
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8.w,
                    runSpacing: 6.h,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      if (formattedCategory.isNotEmpty)
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10.w,
                            vertical: 4.h,
                          ),
                          decoration: BoxDecoration(
                            color: softPrimaryBg,
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: CustomText(
                            text: formattedCategory,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                            color: primaryColor,
                          ),
                        ),
                      if (brand.isNotEmpty)
                        CustomText(
                          text: brand,
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w600,
                          color: secondaryColor,
                        ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  CustomText(
                    text: product.title,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                    color: titleColor,
                    height: 1.3,
                  ),
                  SizedBox(height: 10.h),
                  Wrap(
                    spacing: 12.w,
                    runSpacing: 6.h,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.star_rounded,
                            size: 18.sp,
                            color: AppColors.ratingIconColor,
                          ),
                          SizedBox(width: 4.w),
                          CustomText(
                            text: product.rating.toStringAsFixed(2),
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            color: titleColor,
                          ),
                        ],
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                          vertical: 4.h,
                        ),
                        decoration: BoxDecoration(
                          color: inStock
                              ? softPrimaryBg
                              : (isDark
                                    ? AppColors.discountBadgeBgDark
                                    : AppColors.discountBadgeBgLight),
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        child: CustomText(
                          text: inStock
                              ? 'In Stock (${product.stock})'
                              : 'Out of Stock',
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w600,
                          color: inStock
                              ? primaryColor
                              : AppColors.discountBadgeText,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16.h),
                  Wrap(
                    spacing: 10.w,
                    runSpacing: 4.h,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      CustomText(
                        text:
                            '\$${product.discountedPrice.toStringAsFixed(2)}',
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w800,
                        color: primaryColor,
                      ),
                      if (hasDiscount)
                        CustomText(
                          text: '\$${product.price.toStringAsFixed(2)}',
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                          color: AppColors.strikethroughPrice,
                          decoration: TextDecoration.lineThrough,
                        ),
                    ],
                  ),
                  SizedBox(height: 18.h),
                  CustomText(
                    text: 'Description',
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                    color: titleColor,
                  ),
                  SizedBox(height: 6.h),
                  CustomText(
                    text: product.description,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    color: secondaryColor,
                    height: 1.55,
                  ),
                  SizedBox(height: 18.h),
                  ProductInfoHighlights(
                    warrantyInformation: product.warrantyInformation,
                    shippingInformation: product.shippingInformation,
                    returnPolicy: product.returnPolicy,
                    isDark: isDark,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomBar({
    required BuildContext context,
    required WidgetRef ref,
    required ProductModel product,
    required bool isDark,
  }) {
    final inStock = product.stock > 0;
    final primaryColor = isDark ? AppColors.primaryDark : AppColors.primaryLight;

    return Container(
      padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 14.h),
      decoration: BoxDecoration(
        color: isDark ? AppColors.bottomSheetDark : AppColors.white,
        boxShadow: [
          BoxShadow(
            color: isDark
                ? AppColors.navbarShadowDark
                : AppColors.navbarShadowLight,
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: inStock
            ? Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      text: 'Add to Cart',
                      buttonType: ButtonType.outlined,
                      borderColor: primaryColor,
                      textColor: primaryColor,
                      radius: 14,
                      fontSize: 14.sp,
                      padding: EdgeInsets.symmetric(
                        vertical: 14.h,
                        horizontal: 8.w,
                      ),
                      prefixIcon: Icon(
                        Icons.add_shopping_cart_rounded,
                        size: 18.sp,
                        color: primaryColor,
                      ),
                      onTap: () {
                        ref
                            .read(cartControllerProvider.notifier)
                            .addToCart(product);
                        context.showSuccessSnackBar(
                          '${product.title} added to cart',
                        );
                      },
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: CustomButton(
                      text: 'Purchase',
                      color: AppColors.primaryLight,
                      radius: 14,
                      fontSize: 14.sp,
                      padding: EdgeInsets.symmetric(
                        vertical: 14.h,
                        horizontal: 8.w,
                      ),
                      prefixIcon: Icon(
                        Icons.shopping_bag_outlined,
                        size: 18.sp,
                        color: AppColors.white,
                      ),
                      onTap: () {
                        context.pushNamed('orderSuccess', extra: product.title);
                      },
                    ),
                  ),
                ],
              )
            : CustomButton(
                text: 'Out of Stock',
                isEnabled: false,
                radius: 14,
              ),
      ),
    );
  }
}
