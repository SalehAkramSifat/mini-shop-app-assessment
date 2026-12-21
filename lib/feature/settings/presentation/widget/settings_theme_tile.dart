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
