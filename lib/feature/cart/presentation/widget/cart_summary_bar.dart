import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mini_shop_app/core/constants/app_colors.dart';
import 'package:mini_shop_app/core/widgets/custom_button.dart';
import 'package:mini_shop_app/core/widgets/custom_text.dart';

/// Compact bottom bar showing selected total and the checkout action.
class CartSummaryBar extends StatelessWidget {
  final int selectedItemCount;
  final double selectedSubtotal;
  final bool isDark;
  final VoidCallback? onCheckout;

  const CartSummaryBar({
    super.key,
    required this.selectedItemCount,
    required this.selectedSubtotal,
    required this.isDark,
    this.onCheckout,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = isDark ? AppColors.bottomSheetDark : AppColors.white;
    final borderColor = isDark ? AppColors.borderDark : AppColors.borderLight;
    final titleColor = isDark
        ? AppColors.textPrimaryDark
        : AppColors.textPrimaryLight;
    final secondaryColor = isDark
        ? AppColors.secondaryDark
        : AppColors.secondaryLight;
    final primaryColor = isDark
        ? AppColors.primaryDark
        : AppColors.primaryLight;

    return Container(
      padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 12.h),
      decoration: BoxDecoration(
        color: bgColor,
        border: Border(top: BorderSide(color: borderColor, width: 1)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: selectedItemCount > 0
                      ? 'Total ($selectedItemCount ${selectedItemCount == 1 ? 'item' : 'items'})'
                      : 'Total',
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: secondaryColor,
                ),
                SizedBox(height: 2.h),
                CustomText(
                  text: '\$${selectedSubtotal.toStringAsFixed(2)}',
                  fontSize: 19.sp,
                  fontWeight: FontWeight.w700,
                  color: selectedItemCount > 0 ? primaryColor : titleColor,
                  maxLines: 1,
                ),
              ],
            ),
          ),
          SizedBox(width: 12.w),
          CustomButton(
            text: 'Checkout',
            isEnabled: selectedItemCount > 0,
            isFullWidth: false,
            color: AppColors.primaryLight,
            radius: 12,
            fontSize: 14.sp,
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
            onTap: onCheckout,
          ),
        ],
      ),
    );
  }
}
