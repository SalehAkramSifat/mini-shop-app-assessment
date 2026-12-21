import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:go_router/go_router.dart';
import 'package:mini_shop_app/core/constants/app_colors.dart';
import 'package:mini_shop_app/core/constants/app_images.dart';
import 'package:mini_shop_app/feature/splash/provider/splash_controller.dart';
import 'package:mini_shop_app/routes/app_router.dart';

class SplashScreen extends ConsumerWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<bool>(splashControllerProvider, (previous, isCompleted) {
      if (isCompleted) {
        context.go(AppRoute.navbarScreen);
      }
    });

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SizedBox.expand(
          child: Column(
            children: [
              const Spacer(),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 48.w),
                child: Image.asset(
                  AppImages.appLogo,
                  width: 210.w,
                  fit: BoxFit.contain,
                  errorBuilder: (_, _, _) => Icon(
                    Icons.shopping_bag_outlined,
                    size: 84.sp,
                    color: AppColors.primaryLight,
                  ),
                ),
              ),
              const Spacer(),
              SpinKitThreeBounce(
                color: AppColors.primaryLight,
                size: 28.sp,
              ),
              SizedBox(height: 44.h),
            ],
          ),
        ),
      ),
    );
  }
}
