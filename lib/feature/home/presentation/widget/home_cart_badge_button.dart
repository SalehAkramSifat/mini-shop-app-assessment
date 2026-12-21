import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mini_shop_app/core/constants/app_colors.dart';
import 'package:mini_shop_app/core/extensions/build_context_extensions.dart';
import 'package:mini_shop_app/core/widgets/custom_text.dart';
import 'package:mini_shop_app/feature/cart/provider/cart_controller.dart';
import 'package:mini_shop_app/feature/navbar/controller/navbar_controller.dart';

/// Cart icon button with a live item-count badge for the home app bar.
class HomeCartBadgeButton extends ConsumerWidget {
  const HomeCartBadgeButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = context.isDarkMode;
    final itemCount = ref.watch(
      cartControllerProvider.select((s) => s.totalItemCount),
    );
    final surfaceColor = isDark ? AppColors.cardDark : AppColors.white;
    final borderColor = isDark ? AppColors.borderDark : AppColors.borderLight;
    final iconColor = isDark
        ? AppColors.textPrimaryDark
        : AppColors.textPrimaryLight;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Material(
          color: surfaceColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
            side: BorderSide(color: borderColor, width: 1),
          ),
          child: GestureDetector(
            onTap: () {
              ref.read(navbarIndexProvider.notifier).setTab(NavbarTab.cart);
            },
            child: SizedBox(
              width: 40.r,
              height: 40.r,
              child: Icon(
                Icons.shopping_cart_outlined,
                size: 20.sp,
                color: iconColor,
              ),
            ),
          ),
        ),
        if (itemCount > 0)
          Positioned(
            top: -4.r,
            right: -4.r,
            child: Container(
              constraints: BoxConstraints(minWidth: 18.r, minHeight: 18.r),
              padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 1.h),
              decoration: BoxDecoration(
                color: AppColors.cartBadge,
                borderRadius: BorderRadius.circular(10.r),
                border: Border.all(
                  color: isDark
                      ? AppColors.backgroundDark
                      : AppColors.scaffoldLight,
                  width: 1.5,
                ),
              ),
              alignment: Alignment.center,
              child: CustomText(
                text: itemCount > 99 ? '99+' : '$itemCount',
                fontSize: 10.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.white,
              ),
            ),
          ),
      ],
    );
  }
}
