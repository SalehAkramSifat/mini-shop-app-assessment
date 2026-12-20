import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mini_shop_app/core/constants/app_colors.dart';
import 'package:mini_shop_app/feature/home/presentation/widget/home_shimmer_box.dart';

class HomeCategoryShimmer extends StatelessWidget {
  final bool isDark;

  const HomeCategoryShimmer({super.key, required this.isDark});

  static const List<double> _chipWidths = [56, 78, 96, 84, 90, 82];

  @override
  Widget build(BuildContext context) {
    final borderColor = isDark ? AppColors.borderDark : AppColors.borderLight;
    final cardBg = isDark ? AppColors.cardDark : AppColors.white;
    final textScale = MediaQuery.textScalerOf(context).scale(1.0).clamp(1.0, 1.4);
    final barHeight = (38.h < 38 ? 38.0 : 38.h) * textScale;

    return SizedBox(
      height: barHeight,
      child: HomeShimmerScope(
        isDark: isDark,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          itemCount: _chipWidths.length,
          separatorBuilder: (_, _) => SizedBox(width: 8.w),
          itemBuilder: (context, index) {
            return Container(
              width: _chipWidths[index].w,
              height: barHeight,
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(color: borderColor, width: 1),
              ),
              alignment: Alignment.center,
              padding: EdgeInsets.symmetric(horizontal: 14.w),
              child: HomeShimmerBox(
                width: double.infinity,
                height: 12.h,
                borderRadius: BorderRadius.circular(6.r),
                isDark: isDark,
              ),
            );
          },
        ),
      ),
    );
  }
}
