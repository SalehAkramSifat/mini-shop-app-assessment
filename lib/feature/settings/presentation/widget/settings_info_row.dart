import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mini_shop_app/core/constants/app_colors.dart';
import 'package:mini_shop_app/core/widgets/custom_text.dart';

/// Key-value row displaying static application metadata inside Settings.
class SettingsInfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool isDark;

  const SettingsInfoRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final titleColor = isDark
        ? AppColors.textPrimaryDark
        : AppColors.textPrimaryLight;
    final secondaryColor = isDark
        ? AppColors.secondaryDark
        : AppColors.secondaryLight;
    final iconBg = isDark
        ? AppColors.primarySoftDark
        : AppColors.primarySoftLight;
    final iconColor = isDark ? AppColors.primaryDark : AppColors.primaryLight;

    return Row(
      children: [
        Container(
          width: 34.r,
          height: 34.r,
          decoration: BoxDecoration(
            color: iconBg,
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Icon(icon, size: 17.sp, color: iconColor),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: CustomText(
            text: label,
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
            color: titleColor,
          ),
        ),
        SizedBox(width: 8.w),
        CustomText(
          text: value,
          fontSize: 13.sp,
          fontWeight: FontWeight.w600,
          color: secondaryColor,
        ),
      ],
    );
  }
}
