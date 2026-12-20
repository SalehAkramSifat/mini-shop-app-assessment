import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mini_shop_app/core/constants/app_colors.dart';
import 'package:mini_shop_app/core/widgets/custom_text.dart';

/// Horizontally scrollable category selector chips.
class HomeCategoryList extends StatelessWidget {
  final List<String> categories;
  final String selectedCategory;
  final bool isDark;
  final ValueChanged<String> onSelected;

  const HomeCategoryList({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.isDark,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final activeBg = isDark
        ? AppColors.primarySoftDark
        : AppColors.primarySoftLight;
    final activeBorder = isDark
        ? AppColors.primaryDark
        : AppColors.primaryLight;
    final activeText = isDark ? AppColors.primaryDark : AppColors.primaryLight;

    final inactiveBg = isDark ? AppColors.cardDark : AppColors.white;
    final inactiveBorder = isDark
        ? AppColors.borderDark
        : AppColors.borderLight;
    final inactiveText = isDark
        ? AppColors.secondaryDark
        : AppColors.secondaryLight;

    return SizedBox(
      height: 38.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        itemCount: categories.length,
        separatorBuilder: (_, _) => SizedBox(width: 8.w),
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = category == selectedCategory;

          return Material(
            color: isSelected ? activeBg : inactiveBg,
            borderRadius: BorderRadius.circular(20.r),
            child: InkWell(
              onTap: () => onSelected(category),
              borderRadius: BorderRadius.circular(20.r),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color: isSelected ? activeBorder : inactiveBorder,
                    width: 1,
                  ),
                ),
                alignment: Alignment.center,
                child: CustomText(
                  text: category,
                  fontSize: 13.sp,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  color: isSelected ? activeText : inactiveText,
                  maxLines: 1,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
