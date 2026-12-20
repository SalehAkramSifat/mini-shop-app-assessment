import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mini_shop_app/core/constants/app_colors.dart';
import 'package:mini_shop_app/feature/home/presentation/widget/home_product_card.dart';
import 'package:mini_shop_app/feature/home/presentation/widget/home_shimmer_box.dart';

class HomeProductGridShimmer extends StatelessWidget {
  final bool isDark;
  final int itemCount;

  const HomeProductGridShimmer({
    super.key,
    required this.isDark,
    this.itemCount = 6,
  });

  @override
  Widget build(BuildContext context) {
    return HomeShimmerScope(
      isDark: isDark,
      child: GridView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(16.w, 2.h, 16.w, 20.h),
        itemCount: itemCount,
        gridDelegate: buildHomeProductGridDelegate(context),
        itemBuilder: (_, _) => _HomeProductCardShimmer(isDark: isDark),
      ),
    );
  }
}

class _HomeProductCardShimmer extends StatelessWidget {
  final bool isDark;

  const _HomeProductCardShimmer({required this.isDark});

  @override
  Widget build(BuildContext context) {
    final cardBg = isDark ? AppColors.cardDark : AppColors.cardLight;
    final borderColor = isDark ? AppColors.borderDark : AppColors.borderLight;

    return Container(
      decoration: BoxDecoration(
        color: cardBg,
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
                  child: HomeShimmerBox(isDark: isDark),
                ),
                Positioned(
                  top: 8.h,
                  left: 8.w,
                  child: Container(
                    padding: EdgeInsets.all(2.w),
                    decoration: BoxDecoration(
                      color: cardBg,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: HomeShimmerBox(
                      width: 34.w,
                      height: 15.h,
                      borderRadius: BorderRadius.circular(6.r),
                      isDark: isDark,
                    ),
                  ),
                ),
                Positioned(
                  top: 8.h,
                  right: 8.w,
                  child: Container(
                    width: 30.r,
                    height: 30.r,
                    padding: EdgeInsets.all(5.w),
                    decoration: BoxDecoration(
                      color: cardBg,
                      shape: BoxShape.circle,
                    ),
                    child: HomeShimmerBox(
                      shape: BoxShape.circle,
                      isDark: isDark,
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
                HomeShimmerBox(
                  width: double.infinity,
                  height: 13.h,
                  borderRadius: BorderRadius.circular(6.r),
                  isDark: isDark,
                ),
                SizedBox(height: 5.h),
                HomeShimmerBox(
                  width: 96.w,
                  height: 13.h,
                  borderRadius: BorderRadius.circular(6.r),
                  isDark: isDark,
                ),
                SizedBox(height: 10.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    HomeShimmerBox(
                      width: 58.w,
                      height: 17.h,
                      borderRadius: BorderRadius.circular(6.r),
                      isDark: isDark,
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        HomeShimmerBox(
                          width: 15.w,
                          height: 15.w,
                          borderRadius: BorderRadius.circular(4.r),
                          isDark: isDark,
                        ),
                        SizedBox(width: 4.w),
                        HomeShimmerBox(
                          width: 24.w,
                          height: 13.h,
                          borderRadius: BorderRadius.circular(5.r),
                          isDark: isDark,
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
    );
  }
}
