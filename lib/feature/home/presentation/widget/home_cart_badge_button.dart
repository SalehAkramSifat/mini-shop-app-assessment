import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mini_shop_app/core/constants/app_colors.dart';
import 'package:mini_shop_app/core/widgets/custom_text.dart';

/// Cart icon button with an item-count badge for the home app bar.
class HomeCartBadgeButton extends StatelessWidget {
  final int itemCount;
  final bool isDark;
  final VoidCallback onTap;

  const HomeCartBadgeButton({
    super.key,
    required this.itemCount,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final surfaceColor = isDark ? AppColors.cardDark : AppColors.white;
    final borderColor = isDark ? AppColors.borderDark : AppColors.borderLight;
    final iconColor = isDark
        ? AppColors.textPrimaryDark
        : AppColors.textPrimaryLight;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Material(
          color: surfaceColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
            side: BorderSide(color: borderColor, width: 1),
          ),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(12.r),
            child: SizedBox(
              width: 40.w,
              height: 40.w,
              child: Icon(
                Icons.shopping_cart_outlined,
                size: 20.sp,
                color: iconColor,
              ),
            ),
          ),
        ),
        if (itemCount > 0)
          Positioned(
            top: -4.h,
            right: -4.w,
            child: Container(
              constraints: BoxConstraints(minWidth: 18.w, minHeight: 18.w),
              padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 1.h),
              decoration: BoxDecoration(
                color: AppColors.cartBadge,
                borderRadius: BorderRadius.circular(10.r),
                border: Border.all(
                  color: isDark
                      ? AppColors.backgroundDark
                      : AppColors.scaffoldLight,
                  width: 1.5,
                ),
              ),
              alignment: Alignment.center,
              child: CustomText(
                text: itemCount > 99 ? '99+' : '$itemCount',
                fontSize: 10.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.white,
              ),
            ),
          ),
      ],
    );
  }
}
