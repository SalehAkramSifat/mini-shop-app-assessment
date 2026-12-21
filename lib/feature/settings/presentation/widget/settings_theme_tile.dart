import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mini_shop_app/core/constants/app_colors.dart';
import 'package:mini_shop_app/core/widgets/custom_text.dart';

/// Theme toggle and explicit Light / Dark / System selector for Settings.
class SettingsThemeTile extends StatelessWidget {
  final ThemeMode themeMode;
  final bool isDark;
  final VoidCallback onToggleDark;
  final ValueChanged<ThemeMode> onSelectMode;

  const SettingsThemeTile({
    super.key,
    required this.themeMode,
    required this.isDark,
    required this.onToggleDark,
    required this.onSelectMode,
  });

  @override
  Widget build(BuildContext context) {
    final titleColor = isDark
        ? AppColors.textPrimaryDark
        : AppColors.textPrimaryLight;
    final secondaryColor = isDark
        ? AppColors.secondaryDark
        : AppColors.secondaryLight;
    final primaryColor = isDark
        ? AppColors.primaryDark
        : AppColors.primaryLight;
    final iconBg = isDark
        ? AppColors.primarySoftDark
        : AppColors.primarySoftLight;
    final borderColor = isDark ? AppColors.borderDark : AppColors.borderLight;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 38.r,
              height: 38.r,
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Icon(
                isDark ? Icons.dark_mode_outlined : Icons.light_mode_outlined,
                size: 20.sp,
                color: primaryColor,
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: 'Dark Mode',
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                    color: titleColor,
                  ),
                  SizedBox(height: 2.h),
                  CustomText(
                    text: _themeSubtitle(themeMode),
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: secondaryColor,
                  ),
                ],
              ),
            ),
            Switch.adaptive(
              value: isDark,
              activeTrackColor: primaryColor,
              onChanged: (_) => onToggleDark(),
            ),
          ],
        ),
        SizedBox(height: 12.h),
        Divider(height: 1, color: borderColor),
        SizedBox(height: 12.h),
        Row(
          children: [
            _ThemeModeChip(
              label: 'System',
              icon: Icons.brightness_auto_outlined,
              isSelected: themeMode == ThemeMode.system,
              isDark: isDark,
              onTap: () => onSelectMode(ThemeMode.system),
            ),
            SizedBox(width: 8.w),
            _ThemeModeChip(
              label: 'Light',
              icon: Icons.light_mode_outlined,
              isSelected: themeMode == ThemeMode.light,
              isDark: isDark,
              onTap: () => onSelectMode(ThemeMode.light),
            ),
            SizedBox(width: 8.w),
            _ThemeModeChip(
              label: 'Dark',
              icon: Icons.dark_mode_outlined,
              isSelected: themeMode == ThemeMode.dark,
              isDark: isDark,
              onTap: () => onSelectMode(ThemeMode.dark),
            ),
          ],
        ),
      ],
    );
  }

  String _themeSubtitle(ThemeMode mode) {
    return switch (mode) {
      ThemeMode.system => 'Following device theme',
      ThemeMode.light => 'Light theme active',
      ThemeMode.dark => 'Dark theme active',
    };
  }
}

class _ThemeModeChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final bool isDark;
  final VoidCallback onTap;

  const _ThemeModeChip({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final activeBg = isDark
        ? AppColors.primarySoftDark
        : AppColors.primarySoftLight;
    final activeColor = isDark ? AppColors.primaryDark : AppColors.primaryLight;
    final inactiveBg = isDark ? AppColors.surfaceDark : AppColors.surfaceLight;
    final inactiveColor = isDark
        ? AppColors.secondaryDark
        : AppColors.secondaryLight;
    final borderColor = isSelected
        ? activeColor
        : (isDark ? AppColors.borderDark : AppColors.borderLight);

    return Expanded(
      child: Material(
        color: isSelected ? activeBg : inactiveBg,
        borderRadius: BorderRadius.circular(10.r),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(10.r),
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 9.h, horizontal: 6.w),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(color: borderColor, width: 1),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  size: 15.sp,
                  color: isSelected ? activeColor : inactiveColor,
                ),
                SizedBox(width: 4.w),
                Flexible(
                  child: CustomText(
                    text: label,
                    fontSize: 12.sp,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                    color: isSelected ? activeColor : inactiveColor,
                    maxLines: 1,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
