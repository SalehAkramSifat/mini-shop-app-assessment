import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mini_shop_app/core/constants/app_colors.dart';
import 'package:mini_shop_app/core/widgets/custom_text.dart';

/// Displays warranty, shipping, and return policy highlights for a product.
class ProductInfoHighlights extends StatelessWidget {
  final String warrantyInformation;
  final String shippingInformation;
  final String returnPolicy;
  final bool isDark;

  const ProductInfoHighlights({
    super.key,
    required this.warrantyInformation,
    required this.shippingInformation,
    required this.returnPolicy,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final entries = [
      (
        icon: Icons.verified_user_outlined,
        label: 'Warranty',
        value: warrantyInformation,
      ),
      (
        icon: Icons.local_shipping_outlined,
        label: 'Shipping',
        value: shippingInformation,
      ),
      (
        icon: Icons.assignment_return_outlined,
        label: 'Return Policy',
        value: returnPolicy,
      ),
    ].where((e) => e.value.trim().isNotEmpty).toList();

    if (entries.isEmpty) return const SizedBox.shrink();

    final cardBg = isDark ? AppColors.cardDark : AppColors.white;
    final borderColor = isDark ? AppColors.borderDark : AppColors.borderLight;
    final iconBg = isDark
        ? AppColors.primarySoftDark
        : AppColors.primarySoftLight;
    final iconColor = isDark ? AppColors.primaryDark : AppColors.primaryLight;
    final labelColor = isDark
        ? AppColors.secondaryDark
        : AppColors.secondaryLight;
    final valueColor = isDark
        ? AppColors.textPrimaryDark
        : AppColors.textPrimaryLight;

    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: Column(
        children: List.generate(entries.length, (index) {
          final entry = entries[index];
          return Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 36.r,
                    height: 36.r,
                    decoration: BoxDecoration(
                      color: iconBg,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Icon(entry.icon, size: 18.sp, color: iconColor),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: entry.label,
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w500,
                          color: labelColor,
                        ),
                        SizedBox(height: 2.h),
                        CustomText(
                          text: entry.value,
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w600,
                          color: valueColor,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              if (index < entries.length - 1) ...[
                SizedBox(height: 10.h),
                Divider(height: 1, color: borderColor),
                SizedBox(height: 10.h),
              ],
            ],
          );
        }),
      ),
    );
  }
}
