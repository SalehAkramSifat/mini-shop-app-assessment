import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mini_shop_app/core/constants/app_colors.dart';
import 'package:mini_shop_app/core/widgets/custom_text.dart';

/// Titled card container used to group related settings items.
class SettingsSectionCard extends StatelessWidget {
  final String title;
  final bool isDark;
  final Widget child;

  const SettingsSectionCard({
    super.key,
    required this.title,
    required this.isDark,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final cardBg = isDark ? AppColors.cardDark : AppColors.cardLight;
    final borderColor = isDark ? AppColors.borderDark : AppColors.borderLight;
    final sectionTitleColor = isDark
        ? AppColors.secondaryDark
        : AppColors.secondaryLight;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 4.w, bottom: 8.h),
          child: CustomText(
            text: title,
            fontSize: 13.sp,
            fontWeight: FontWeight.w600,
            color: sectionTitleColor,
          ),
        ),
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(14.w),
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
          child: child,
        ),
      ],
    );
  }
}
