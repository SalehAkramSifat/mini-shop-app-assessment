import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mini_shop_app/core/constants/app_colors.dart';
import 'package:mini_shop_app/core/widgets/custom_text.dart';
import 'package:mini_shop_app/feature/cart/model/cart_item_model.dart';

class CartItemCard extends StatelessWidget {
  final CartItemModel item;
  final bool isDark;
  final VoidCallback onToggleSelect;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onRemove;
  final VoidCallback? onTap;

  const CartItemCard({
    super.key,
    required this.item,
    required this.isDark,
    required this.onToggleSelect,
    required this.onIncrement,
    required this.onDecrement,
    required this.onRemove,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final product = item.product;
    final cardBg = isDark ? AppColors.cardDark : AppColors.cardLight;
    final borderColor = item.isSelected
        ? (isDark ? AppColors.primaryDark : AppColors.primaryLight)
        : (isDark ? AppColors.borderDark : AppColors.borderLight);
    final imageBg = isDark ? AppColors.surfaceDark : AppColors.surfaceLight;
    final titleColor = isDark
        ? AppColors.textPrimaryDark
        : AppColors.textPrimaryLight;
    final secondaryColor = isDark
        ? AppColors.secondaryDark
        : AppColors.secondaryLight;
    final primaryColor = isDark
        ? AppColors.primaryDark
        : AppColors.primaryLight;

    final maxStock = product.stock > 0 ? product.stock : 999;
    final canDecrement = item.quantity > 1;
    final canIncrement = item.quantity < maxStock;

    return Material(
      color: cardBg,
      borderRadius: BorderRadius.circular(16.r),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: borderColor,
              width: item.isSelected ? 1.3 : 1,
            ),
            boxShadow: isDark
                ? null
                : [
                    const BoxShadow(
                      color: AppColors.cardShadowLight,
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    ),
                  ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 24.r,
                height: 24.r,
                child: Checkbox(
                  value: item.isSelected,
                  onChanged: (_) => onToggleSelect(),
                  activeColor: primaryColor,
                  checkColor: AppColors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6.r),
                  ),
                  side: BorderSide(color: secondaryColor, width: 1.4),
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              ),
              SizedBox(width: 10.w),
              ClipRRect(
                borderRadius: BorderRadius.circular(12.r),
                child: Container(
                  width: 78.r,
                  height: 78.r,
                  color: imageBg,
                  child: product.thumbnail.isEmpty
                      ? Icon(
                          Icons.shopping_bag_outlined,
                          size: 28.sp,
                          color: secondaryColor,
                        )
                      : Image.network(
                          product.thumbnail,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => Icon(
                            Icons.shopping_bag_outlined,
                            size: 28.sp,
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
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: CustomText(
                            text: product.title,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            color: titleColor,
                            maxLines: 2,
                            height: 1.3,
                          ),
                        ),
                        SizedBox(width: 6.w),
                        GestureDetector(
                          onTap: onRemove,
                          child: Padding(
                            padding: EdgeInsets.all(4.r),
                            child: Icon(
                              Icons.delete_outline_rounded,
                              size: 19.sp,
                              color: AppColors.error,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4.h),
                    Wrap(
                      spacing: 6.w,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        CustomText(
                          text: '\$${item.unitPrice.toStringAsFixed(2)}',
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w700,
                          color: primaryColor,
                        ),
                        if (product.discountPercentage > 0)
                          CustomText(
                            text: '\$${product.price.toStringAsFixed(2)}',
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w400,
                            color: AppColors.strikethroughPrice,
                            decoration: TextDecoration.lineThrough,
                          ),
                      ],
                    ),
                    SizedBox(height: 10.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: CustomText(
                            text:
                                'Total: \$${item.lineTotal.toStringAsFixed(2)}',
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w700,
                            color: titleColor,
                            maxLines: 1,
                          ),
                        ),
                        SizedBox(width: 8.w),
                        _QuantityStepper(
                          quantity: item.quantity,
                          canDecrement: canDecrement,
                          canIncrement: canIncrement,
                          isDark: isDark,
                          onDecrement: onDecrement,
                          onIncrement: onIncrement,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuantityStepper extends StatelessWidget {
  final int quantity;
  final bool canDecrement;
  final bool canIncrement;
  final bool isDark;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;

  const _QuantityStepper({
    required this.quantity,
    required this.canDecrement,
    required this.canIncrement,
    required this.isDark,
    required this.onDecrement,
    required this.onIncrement,
  });

  @override
  Widget build(BuildContext context) {
    final surfaceBg = isDark ? AppColors.surfaceDark : AppColors.surfaceLight;
    final borderColor = isDark ? AppColors.borderDark : AppColors.borderLight;
    final textColor = isDark
        ? AppColors.textPrimaryDark
        : AppColors.textPrimaryLight;
    final activeColor = isDark ? AppColors.primaryDark : AppColors.primaryLight;
    final disabledColor = isDark
        ? AppColors.secondaryDark.withValues(alpha: 0.4)
        : AppColors.secondaryLight.withValues(alpha: 0.4);

    return Container(
      decoration: BoxDecoration(
        color: surfaceBg,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _StepperButton(
            icon: Icons.remove_rounded,
            enabled: canDecrement,
            activeColor: textColor,
            disabledColor: disabledColor,
            onTap: onDecrement,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: CustomText(
              text: '$quantity',
              fontSize: 13.sp,
              fontWeight: FontWeight.w700,
              color: textColor,
            ),
          ),
          _StepperButton(
            icon: Icons.add_rounded,
            enabled: canIncrement,
            activeColor: activeColor,
            disabledColor: disabledColor,
            onTap: onIncrement,
          ),
        ],
      ),
    );
  }
}

class _StepperButton extends StatelessWidget {
  final IconData icon;
  final bool enabled;
  final Color activeColor;
  final Color disabledColor;
  final VoidCallback onTap;

  const _StepperButton({
    required this.icon,
    required this.enabled,
    required this.activeColor,
    required this.disabledColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: SizedBox(
        width: 28.r,
        height: 28.r,
        child: Icon(
          icon,
          size: 16.sp,
          color: enabled ? activeColor : disabledColor,
        ),
      ),
    );
  }
}
