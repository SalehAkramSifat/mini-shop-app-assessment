import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mini_shop_app/core/constants/app_colors.dart';
import 'package:mini_shop_app/core/extensions/build_context_extensions.dart';
import 'package:mini_shop_app/core/widgets/custom_appbar.dart';
import 'package:mini_shop_app/core/widgets/custom_button.dart';
import 'package:mini_shop_app/core/widgets/custom_empty_message.dart';
import 'package:mini_shop_app/core/widgets/custom_text.dart';
import 'package:mini_shop_app/feature/cart/model/cart_item_model.dart';
import 'package:mini_shop_app/feature/cart/provider/cart_controller.dart';
import 'package:mini_shop_app/feature/cart/state/cart_state.dart';

class CheckoutSummaryScreen extends ConsumerWidget {
  const CheckoutSummaryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = context.isDarkMode;
    final cartState = ref.watch(cartControllerProvider);
    final items = cartState.selectedItems.isNotEmpty
        ? cartState.selectedItems
        : cartState.items;

    final subtotal = items.fold(0.0, (sum, item) => sum + item.lineTotal);
    final total = subtotal + CartState.deliveryCharge;

    final bgColor = isDark ? AppColors.backgroundDark : AppColors.scaffoldLight;
    final titleColor = isDark
        ? AppColors.textPrimaryDark
        : AppColors.textPrimaryLight;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: CustomAppbar(
        mode: AppBarMode.textWithBack,
        title: 'Checkout Summary',
        backgroundColor: bgColor,
        titleColor: titleColor,
        backIconColor: titleColor,
      ),
      body: items.isEmpty
          ? CustomEmptyState(
              icon: Icons.shopping_cart_outlined,
              customTitle: 'No Items to Checkout',
              customMessage: 'Add items to your cart before placing an order.',
              actionLabel: 'Go Back',
              onActionTap: () => GoRouter.of(context).pop(),
            )
          : SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 24.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _OrderItemsCard(items: items, isDark: isDark),
                  SizedBox(height: 16.h),
                  _PriceSummaryCard(
                    subtotal: subtotal,
                    deliveryCharge: CartState.deliveryCharge,
                    total: total,
                    isDark: isDark,
                  ),
                ],
              ),
            ),
      bottomNavigationBar: items.isEmpty
          ? null
          : _buildBottomBar(
              isDark: isDark,
              onPlaceOrder: () {
                ref.read(cartControllerProvider.notifier).clearCart();
                context.pushReplacementNamed('orderSuccess');
              },
            ),
    );
  }

  Widget _buildBottomBar({
    required bool isDark,
    required VoidCallback onPlaceOrder,
  }) {
    final borderColor = isDark ? AppColors.borderDark : AppColors.borderLight;

    return Container(
      padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 14.h),
      decoration: BoxDecoration(
        color: isDark ? AppColors.bottomSheetDark : AppColors.white,
        border: Border(top: BorderSide(color: borderColor, width: 1)),
      ),
      child: SafeArea(
        top: false,
        child: CustomButton(
          text: 'Place Order',
          color: AppColors.primaryLight,
          radius: 14,
          onTap: onPlaceOrder,
        ),
      ),
    );
  }
}

class _OrderItemsCard extends StatelessWidget {
  final List<CartItemModel> items;
  final bool isDark;

  const _OrderItemsCard({required this.items, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final cardBg = isDark ? AppColors.cardDark : AppColors.cardLight;
    final borderColor = isDark ? AppColors.borderDark : AppColors.borderLight;
    final titleColor = isDark
        ? AppColors.textPrimaryDark
        : AppColors.textPrimaryLight;
    final secondaryColor = isDark
        ? AppColors.secondaryDark
        : AppColors.secondaryLight;
    final imageBg = isDark ? AppColors.surfaceDark : AppColors.surfaceLight;

    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            text: 'Order Items (${items.length})',
            fontSize: 15.sp,
            fontWeight: FontWeight.w700,
            color: titleColor,
          ),
          SizedBox(height: 12.h),
          ...List.generate(items.length, (index) {
            final item = items[index];
            final product = item.product;
            return Column(
              children: [
                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10.r),
                      child: Container(
                        width: 48.r,
                        height: 48.r,
                        color: imageBg,
                        child: Image.network(
                          product.thumbnail,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => Icon(
                            Icons.shopping_bag_outlined,
                            size: 20.sp,
                            color: secondaryColor,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: product.title,
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w600,
                            color: titleColor,
                            maxLines: 1,
                          ),
                          SizedBox(height: 2.h),
                          CustomText(
                            text:
                                '${item.quantity} × \$${item.unitPrice.toStringAsFixed(2)}',
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            color: secondaryColor,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 8.w),
                    CustomText(
                      text: '\$${item.lineTotal.toStringAsFixed(2)}',
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w700,
                      color: titleColor,
                    ),
                  ],
                ),
                if (index < items.length - 1) ...[
                  SizedBox(height: 10.h),
                  Divider(height: 1, color: borderColor),
                  SizedBox(height: 10.h),
                ],
              ],
            );
          }),
        ],
      ),
    );
  }
}

class _PriceSummaryCard extends StatelessWidget {
  final double subtotal;
  final double deliveryCharge;
  final double total;
  final bool isDark;

  const _PriceSummaryCard({
    required this.subtotal,
    required this.deliveryCharge,
    required this.total,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final cardBg = isDark ? AppColors.cardDark : AppColors.cardLight;
    final borderColor = isDark ? AppColors.borderDark : AppColors.borderLight;
    final titleColor = isDark
        ? AppColors.textPrimaryDark
        : AppColors.textPrimaryLight;
    final secondaryColor = isDark
        ? AppColors.secondaryDark
        : AppColors.secondaryLight;
    final primaryColor = isDark
        ? AppColors.primaryDark
        : AppColors.primaryLight;

    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            text: 'Payment Summary',
            fontSize: 15.sp,
            fontWeight: FontWeight.w700,
            color: titleColor,
          ),
          SizedBox(height: 12.h),
          _SummaryRow(
            label: 'Subtotal',
            value: '\$${subtotal.toStringAsFixed(2)}',
            labelColor: secondaryColor,
            valueColor: titleColor,
          ),
          SizedBox(height: 8.h),
          _SummaryRow(
            label: 'Delivery Charge',
            value: '\$${deliveryCharge.toStringAsFixed(2)}',
            labelColor: secondaryColor,
            valueColor: titleColor,
          ),
          SizedBox(height: 12.h),
          Divider(height: 1, color: borderColor),
          SizedBox(height: 12.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomText(
                text: 'Total',
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                color: titleColor,
              ),
              CustomText(
                text: '\$${total.toStringAsFixed(2)}',
                fontSize: 19.sp,
                fontWeight: FontWeight.w800,
                color: primaryColor,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final Color labelColor;
  final Color valueColor;

  const _SummaryRow({
    required this.label,
    required this.value,
    required this.labelColor,
    required this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomText(
          text: label,
          fontSize: 14.sp,
          fontWeight: FontWeight.w400,
          color: labelColor,
        ),
        CustomText(
          text: value,
          fontSize: 14.sp,
          fontWeight: FontWeight.w600,
          color: valueColor,
        ),
      ],
    );
  }
}
