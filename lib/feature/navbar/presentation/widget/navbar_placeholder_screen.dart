import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mini_shop_app/core/constants/app_colors.dart';
import 'package:mini_shop_app/core/extensions/build_context_extensions.dart';
import 'package:mini_shop_app/core/widgets/custom_text.dart';

class NavbarPlaceholderScreen extends StatelessWidget {
  final String title;
  final IconData icon;

  const NavbarPlaceholderScreen({
    super.key,
    required this.title,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final foreground = isDark
        ? AppColors.textPrimaryDark
        : AppColors.textPrimaryLight;

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.backgroundDark
          : AppColors.scaffoldLight,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 48.sp, color: foreground),
            SizedBox(height: 12.h),
            CustomText(
              text: title,
              fontSize: 20.sp,
              fontWeight: FontWeight.w600,
              color: foreground,
            ),
          ],
        ),
      ),
    );
  }
}
