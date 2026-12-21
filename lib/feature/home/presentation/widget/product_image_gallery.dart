import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mini_shop_app/core/constants/app_colors.dart';
import 'package:mini_shop_app/core/widgets/custom_text.dart';

/// Swipeable image gallery with page indicator dots and discount badge.
class ProductImageGallery extends StatefulWidget {
  final int productId;
  final List<String> images;
  final double discountPercentage;
  final bool isInCart;
  final VoidCallback? onCartTap;
  final bool isDark;

  const ProductImageGallery({
    super.key,
    required this.productId,
    required this.images,
    required this.discountPercentage,
    this.isInCart = false,
    this.onCartTap,
    required this.isDark,
  });

  @override
  State<ProductImageGallery> createState() => _ProductImageGalleryState();
}

class _ProductImageGalleryState extends State<ProductImageGallery> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final galleryHeight = 280.h.clamp(220.0, 340.0);
    final surfaceBg = widget.isDark
        ? AppColors.surfaceDark
        : AppColors.surfaceLight;
    final borderColor = widget.isDark
        ? AppColors.borderDark
        : AppColors.borderLight;
    final fallbackColor = widget.isDark
        ? AppColors.secondaryDark
        : AppColors.secondaryLight;
    final activeDotColor = widget.isDark
        ? AppColors.primaryDark
        : AppColors.primaryLight;
    final inactiveDotColor = widget.isDark
        ? AppColors.borderDark
        : AppColors.borderLight;
    final discountBg = widget.isDark
        ? AppColors.discountBadgeBgDark
        : AppColors.discountBadgeBgLight;

    return Container(
      height: galleryHeight,
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: surfaceBg,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(19.r),
            child: widget.images.isEmpty
                ? Center(
                    child: Icon(
                      Icons.shopping_bag_outlined,
                      size: 56.sp,
                      color: fallbackColor,
                    ),
                  )
                : PageView.builder(
                    controller: _pageController,
                    itemCount: widget.images.length,
                    onPageChanged: (index) {
                      setState(() => _currentPage = index);
                    },
                    itemBuilder: (context, index) {
                      final imageWidget = Image.network(
                        widget.images[index],
                        fit: BoxFit.contain,
                        loadingBuilder: (context, child, progress) {
                          if (progress == null) return child;
                          return Center(
                            child: CircularProgressIndicator(
                              strokeWidth: 2.2,
                              color: activeDotColor,
                            ),
                          );
                        },
                        errorBuilder: (_, _, _) => Center(
                          child: Icon(
                            Icons.shopping_bag_outlined,
                            size: 56.sp,
                            color: fallbackColor,
                          ),
                        ),
                      );

                      if (index == 0) {
                        return Hero(
                          tag: 'product-image-${widget.productId}',
                          child: imageWidget,
                        );
                      }
                      return imageWidget;
                    },
                  ),
          ),
          if (widget.discountPercentage >= 1)
            Positioned(
              top: 12.h,
              left: 12.w,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: discountBg,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: CustomText(
                  text: '${widget.discountPercentage.round()}% OFF',
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.discountBadgeText,
                ),
              ),
            ),
          if (widget.onCartTap != null)
            Positioned(
              top: 12.h,
              right: 12.w,
              child: Material(
                color: widget.isDark
                    ? AppColors.cardDark.withValues(alpha: 0.9)
                    : AppColors.white.withValues(alpha: 0.95),
                shape: const CircleBorder(),
                elevation: 2,
                child: InkWell(
                  onTap: widget.onCartTap,
                  customBorder: const CircleBorder(),
                  child: SizedBox(
                    width: 38.r,
                    height: 38.r,
                    child: Icon(
                      widget.isInCart
                          ? Icons.shopping_cart_rounded
                          : Icons.add_shopping_cart_rounded,
                      size: 19.sp,
                      color: widget.isInCart ? activeDotColor : fallbackColor,
                    ),
                  ),
                ),
              ),
            ),
          if (widget.images.length > 1)
            Positioned(
              bottom: 12.h,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(widget.images.length, (index) {
                  final isActive = index == _currentPage;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: EdgeInsets.symmetric(horizontal: 3.w),
                    width: isActive ? 18.w : 7.w,
                    height: 7.w,
                    decoration: BoxDecoration(
                      color: isActive ? activeDotColor : inactiveDotColor,
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                  );
                }),
              ),
            ),
        ],
      ),
    );
  }
}
