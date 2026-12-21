import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mini_shop_app/core/constants/app_colors.dart';
import 'package:mini_shop_app/core/extensions/build_context_extensions.dart';
import 'package:mini_shop_app/core/widgets/custom_button.dart';
import 'package:mini_shop_app/core/widgets/custom_text.dart';
import 'package:mini_shop_app/feature/navbar/controller/navbar_controller.dart';

/// Simple dummy confirmation screen shown after placing an order or purchasing.
class OrderSuccessScreen extends ConsumerWidget {
  final String? productTitle;

  const OrderSuccessScreen({super.key, this.productTitle});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = context.isDarkMode;
    final bgColor = isDark ? AppColors.backgroundDark : AppColors.scaffoldLight;
    final titleColor = isDark
        ? AppColors.textPrimaryDark
        : AppColors.textPrimaryLight;
    final subtitleColor = isDark
        ? AppColors.secondaryDark
        : AppColors.secondaryLight;
    final primaryColor = isDark
        ? AppColors.primaryDark
        : AppColors.primaryLight;
    final badgeBg = isDark
        ? AppColors.primarySoftDark
        : AppColors.primarySoftLight;

    final hasProductTitle =
        productTitle != null && productTitle!.trim().isNotEmpty;

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 96.r,
                  height: 96.r,
                  decoration: BoxDecoration(
                    color: badgeBg,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.check_circle_rounded,
                    size: 56.sp,
                    color: primaryColor,
                  ),
                ),
                SizedBox(height: 24.h),
                CustomText(
                  text: 'Purchase Successful!',
                  fontSize: 22.sp,
                  fontWeight: FontWeight.w700,
                  color: titleColor,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 10.h),
                CustomText(
                  text: hasProductTitle
                      ? 'Your order for "${productTitle!.trim()}" has been placed successfully.'
                      : 'Thank you for your order. Your purchase has been confirmed.',
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  color: subtitleColor,
                  textAlign: TextAlign.center,
                  height: 1.5,
                ),
                SizedBox(height: 32.h),
                CustomButton(
                  text: 'Continue Shopping',
                  color: AppColors.primaryLight,
                  radius: 14,
                  onTap: () {
                    ref
                        .read(navbarIndexProvider.notifier)
                        .setTab(NavbarTab.home);
                    context.goNamed('navbarScreen');
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
