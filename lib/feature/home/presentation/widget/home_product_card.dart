import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mini_shop_app/core/constants/app_colors.dart';
import 'package:mini_shop_app/core/widgets/custom_text.dart';

/// Product summary card used in the 2-column home product grid.
class HomeProductCard extends StatelessWidget {
  final String title;
  final String thumbnailUrl;
  final double price;
  final double rating;
  final double discountPercentage;
  final bool isDark;
  final VoidCallback? onTap;

  const HomeProductCard({
    super.key,
    required this.title,
    required this.thumbnailUrl,
    required this.price,
    required this.rating,
    this.discountPercentage = 0,
    required this.isDark,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cardBg = isDark ? AppColors.cardDark : AppColors.cardLight;
    final imageBg = isDark ? AppColors.surfaceDark : AppColors.surfaceLight;
    final borderColor = isDark ? AppColors.borderDark : AppColors.borderLight;
    final titleColor = isDark
        ? AppColors.textPrimaryDark
        : AppColors.textPrimaryLight;
    final priceColor = isDark ? AppColors.primaryDark : AppColors.primaryLight;
    final ratingTextColor = isDark
        ? AppColors.secondaryDark
        : AppColors.secondaryLight;
    final discountBg = isDark
        ? AppColors.discountBadgeBgDark
        : AppColors.discountBadgeBgLight;

    return Material(
      color: cardBg,
      borderRadius: BorderRadius.circular(16.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16.r),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: borderColor, width: 1),
            boxShadow: isDark
                ? null
                : [
                    const BoxShadow(
                      color: AppColors.cardShadowLight,
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    ),
                  ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(15.r),
                      ),
                      child: Container(
                        color: imageBg,
                        child: Image.network(
                          thumbnailUrl,
                          fit: BoxFit.cover,
                          loadingBuilder: (context, child, progress) {
                            if (progress == null) return child;
                            return Center(
                              child: Icon(
                                Icons.image_outlined,
                                size: 28.sp,
                                color: ratingTextColor,
                              ),
                            );
                          },
                          errorBuilder: (_, _, _) => Center(
                            child: Icon(
                              Icons.shopping_bag_outlined,
                              size: 32.sp,
                              color: ratingTextColor,
                            ),
                          ),
                        ),
                      ),
                    ),
                    if (discountPercentage >= 1)
                      Positioned(
                        top: 8.h,
                        left: 8.w,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 7.w,
                            vertical: 3.h,
                          ),
                          decoration: BoxDecoration(
                            color: discountBg,
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: CustomText(
                            text: '-${discountPercentage.round()}%',
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w700,
                            color: AppColors.discountBadgeText,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(10.w, 10.h, 10.w, 10.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CustomText(
                      text: title,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                      color: titleColor,
                      maxLines: 2,
                      height: 1.3,
                    ),
                    SizedBox(height: 8.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: CustomText(
                            text: '\$${price.toStringAsFixed(2)}',
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w700,
                            color: priceColor,
                            maxLines: 1,
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.star_rounded,
                              size: 16.sp,
                              color: AppColors.ratingIconColor,
                            ),
                            SizedBox(width: 2.w),
                            CustomText(
                              text: rating.toStringAsFixed(1),
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w600,
                              color: ratingTextColor,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
