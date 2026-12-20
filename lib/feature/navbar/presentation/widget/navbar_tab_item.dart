import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mini_shop_app/core/constants/app_colors.dart';
import 'package:mini_shop_app/core/widgets/custom_text.dart';

class NavbarItemData {
  final String label;
  final IconData icon;
  final IconData activeIcon;

  const NavbarItemData({
    required this.label,
    required this.icon,
    required this.activeIcon,
  });
}

class NavbarTabItem extends StatelessWidget {
  final NavbarItemData item;
  final bool isSelected;
  final bool isDark;
  final VoidCallback onTap;

  const NavbarTabItem({
    super.key,
    required this.item,
    required this.isSelected,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final activeColor = isDark ? AppColors.primaryDark : AppColors.primaryLight;
    final inactiveColor = isDark
        ? AppColors.secondaryDark
        : AppColors.secondaryLight;
    final activePillColor = isDark
        ? AppColors.primarySoftDark
        : AppColors.primarySoftLight;

    final foregroundColor = isSelected ? activeColor : inactiveColor;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Material(
        color: AppColors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16.r),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeInOut,
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
            decoration: BoxDecoration(
              color: isSelected ? activePillColor : AppColors.transparent,
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  isSelected ? item.activeIcon : item.icon,
                  size: 24.sp,
                  color: foregroundColor,
                ),
                SizedBox(height: 4.h),
                CustomText(
                  text: item.label,
                  fontSize: 12.sp,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  color: foregroundColor,
                  maxLines: 1,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
