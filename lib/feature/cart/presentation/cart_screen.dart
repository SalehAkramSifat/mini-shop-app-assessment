import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mini_shop_app/core/constants/app_colors.dart';
import 'package:mini_shop_app/core/extensions/build_context_extensions.dart';
import 'package:mini_shop_app/core/widgets/custom_appbar.dart';
import 'package:mini_shop_app/core/widgets/custom_empty_message.dart';
import 'package:mini_shop_app/core/widgets/custom_text.dart';
import 'package:mini_shop_app/feature/cart/presentation/widget/cart_item_card.dart';
import 'package:mini_shop_app/feature/cart/presentation/widget/cart_summary_bar.dart';
import 'package:mini_shop_app/feature/cart/provider/cart_controller.dart';
import 'package:mini_shop_app/feature/cart/state/cart_state.dart';
import 'package:mini_shop_app/feature/navbar/controller/navbar_controller.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = context.isDarkMode;
    final cartState = ref.watch(cartControllerProvider);
    final bgColor = isDark ? AppColors.backgroundDark : AppColors.scaffoldLight;
    final titleColor = isDark
        ? AppColors.textPrimaryDark
        : AppColors.textPrimaryLight;
    final primaryColor = isDark
        ? AppColors.primaryDark
        : AppColors.primaryLight;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: CustomAppbar(
        mode: AppBarMode.textWithTrailing,
        showBackIcon: false,
        centerTitle: false,
        title: 'My Cart',
        fontSize: 20.sp,
        fontWeight: FontWeight.w700,
        backgroundColor: bgColor,
        titleColor: titleColor,
        trailingIcon: cartState.isEmpty
            ? null
            : TextButton(
                onPressed: () {
                  ref.read(cartControllerProvider.notifier).clearCart();
                },
                child: CustomText(
                  text: 'Clear All',
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.error,
                ),
              ),
      ),
      body: _buildBody(
        context: context,
        ref: ref,
        cartState: cartState,
        isDark: isDark,
        primaryColor: primaryColor,
      ),
    );
  }

  Widget _buildBody({
    required BuildContext context,
    required WidgetRef ref,
    required CartState cartState,
    required bool isDark,
    required Color primaryColor,
  }) {
    if (cartState.isLoading && cartState.isEmpty) {
      return Center(
        child: CircularProgressIndicator(color: primaryColor),
      );
    }

    if (cartState.isEmpty) {
      return CustomEmptyState(
        icon: Icons.shopping_cart_outlined,
        customTitle: 'Your Cart is Empty',
        customMessage:
            'Tap the heart icon on any product or add items from product details.',
        actionLabel: 'Browse Products',
        onActionTap: () {
          ref.read(navbarIndexProvider.notifier).setTab(NavbarTab.home);
        },
      );
    }

    final controller = ref.read(cartControllerProvider.notifier);

    return Column(
      children: [
        _buildSelectionHeader(
          cartState: cartState,
          isDark: isDark,
          primaryColor: primaryColor,
          onToggleAll: controller.toggleSelectAll,
        ),
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.fromLTRB(16.w, 6.h, 16.w, 16.h),
            itemCount: cartState.items.length,
            separatorBuilder: (_, _) => SizedBox(height: 12.h),
            itemBuilder: (context, index) {
              final item = cartState.items[index];
              final product = item.product;

              return CartItemCard(
                item: item,
                isDark: isDark,
                onToggleSelect: () =>
                    controller.toggleItemSelection(product.id),
                onIncrement: () => controller.incrementQuantity(product.id),
                onDecrement: () => controller.decrementQuantity(product.id),
                onRemove: () => controller.removeItem(product.id),
                onTap: () {
                  context.pushNamed(
                    'productDetails',
                    pathParameters: {'id': '${product.id}'},
                    extra: product,
                  );
                },
              );
            },
          ),
        ),
        CartSummaryBar(
          selectedItemCount: cartState.selectedItemCount,
          selectedSubtotal: cartState.selectedSubtotal,
          isDark: isDark,
          onCheckout: () {
            controller.removeSelectedItems();
            context.pushNamed('orderSuccess');
          },
        ),
      ],
    );
  }

  Widget _buildSelectionHeader({
    required CartState cartState,
    required bool isDark,
    required Color primaryColor,
    required VoidCallback onToggleAll,
  }) {
    final secondaryColor = isDark
        ? AppColors.secondaryDark
        : AppColors.secondaryLight;
    final textColor = isDark
        ? AppColors.textPrimaryDark
        : AppColors.textPrimaryLight;

    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 6.h, 16.w, 6.h),
      child: Align(
        alignment: Alignment.centerLeft,
        child: InkWell(
          onTap: onToggleAll,
          borderRadius: BorderRadius.circular(8.r),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 2.w),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 22.r,
                  height: 22.r,
                  child: Checkbox(
                    value: cartState.areAllSelected,
                    onChanged: (_) => onToggleAll(),
                    activeColor: primaryColor,
                    checkColor: AppColors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                    side: BorderSide(color: secondaryColor, width: 1.4),
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                ),
                SizedBox(width: 8.w),
                CustomText(
                  text:
                      'Select All (${cartState.selectedItemCount}/${cartState.items.length})',
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                  color: textColor,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
