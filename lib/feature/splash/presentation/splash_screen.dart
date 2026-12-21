import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:go_router/go_router.dart';
import 'package:mini_shop_app/core/constants/app_colors.dart';
import 'package:mini_shop_app/core/constants/app_images.dart';
import 'package:mini_shop_app/core/extensions/build_context_extensions.dart';
import 'package:mini_shop_app/feature/splash/provider/splash_controller.dart';
import 'package:mini_shop_app/routes/app_router.dart';

class SplashScreen extends ConsumerWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = context.isDarkMode;

    ref.listen<bool>(splashControllerProvider, (previous, isCompleted) {
      if (isCompleted) {
        context.go(AppRoute.navbarScreen);
      }
    });

    final bgColor = isDark ? AppColors.backgroundDark : AppColors.white;
    final overlayStyle = (isDark
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark)
        .copyWith(statusBarColor: AppColors.transparent);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: overlayStyle,
      child: Scaffold(
        backgroundColor: bgColor,
        body: SafeArea(
          child: SizedBox.expand(
            child: Column(
              children: [
                const Spacer(),
                _buildLogo(isDark),
                const Spacer(),
                SpinKitThreeBounce(
                  color: AppColors.splashAccent,
                  size: 28.sp,
                ),
                SizedBox(height: 44.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLogo(bool isDark) {
    if (!isDark) {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Image.asset(
          AppImages.appLogo,
          width: 270.r,
          fit: BoxFit.contain,
          errorBuilder: (_, _, _) => Icon(
            Icons.shopping_bag_outlined,
            size: 84.sp,
            color: AppColors.splashAccent,
          ),
        ),
      );
    }

    // Crops excess built-in white margin from the flattened PNG so it sits as a
    // compact, intentional light badge against the dark splash background.
    return Container(
      width: 210.r,
      height: 164.r,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(28.r),
        border: Border.all(color: AppColors.borderDark, width: 1),
        boxShadow: [
          BoxShadow(
            color: AppColors.splashAccent.withValues(alpha: 0.14),
            blurRadius: 28,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(27.r),
        child: OverflowBox(
          maxWidth: 220.r,
          maxHeight: 220.r,
          child: Transform.scale(
            scale: 1.45,
            child: Image.asset(
              AppImages.appLogo,
              width: 210.r,
              height: 210.r,
              fit: BoxFit.contain,
              errorBuilder: (_, _, _) => Icon(
                Icons.shopping_bag_outlined,
                size: 72.sp,
                color: AppColors.splashAccent,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
