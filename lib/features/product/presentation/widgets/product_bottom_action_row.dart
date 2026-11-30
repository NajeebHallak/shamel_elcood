import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/toast_helper.dart';
import 'package:al_attrash/features/order/data/model/cart/cart_item_model.dart';
import 'package:al_attrash/features/order/presentation/cubit/cart/cart_cubit.dart';
import 'package:al_attrash/features/product/data/model/product_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ProductBottomActionRow extends StatelessWidget {
  final ProductModel product;
  final int quantity;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  const ProductBottomActionRow({
    super.key,
    required this.product,
    required this.quantity,
    required this.onIncrement,
    required this.onDecrement,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsets.only(
        top: 14.rH,
        bottom: 14.rH + MediaQuery.paddingOf(context).bottom,
        left: 20.rW,
        right: 20.rW,
      ),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.rW)),
        border: Border(
          top: BorderSide(color: colorScheme.outline.withValues(alpha: 0.12)),
        ),
      ),
      child: Row(
        children: [
          // 💰 السعر الإجمالي
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'الإجمالي',
                style: AppTextStyle.textStylelabel(context).copyWith(
                  color: colorScheme.onSurfaceVariant,
                  fontSize: 12.rSp,
                ),
              ),
              AppGap.h2,
              Text(
                '\$${(product.price * quantity).toStringAsFixed(2)}',
                style: AppTextStyle.textStyleTitleBold(context).copyWith(
                  color: colorScheme.primary,
                  fontSize: 18.rSp,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          AppGap.w16,

          // 🔢 عداد الكمية
          Container(
            height: 42.rH,
            decoration: BoxDecoration(
              border: Border.all(
                color: colorScheme.outline.withValues(alpha: 0.3),
              ),
              borderRadius: BorderRadius.circular(21.rW),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  padding: EdgeInsets.zero,
                  iconSize: 18.rW,
                  icon: const Icon(Icons.remove),
                  color: colorScheme.onSurface,
                  onPressed: onDecrement,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.rW),
                  child: Text(
                    '$quantity',
                    style: AppTextStyle.textStyleTitleBold(
                      context,
                    ).copyWith(fontSize: 15.rSp),
                  ),
                ),
                IconButton(
                  padding: EdgeInsets.zero,
                  iconSize: 18.rW,
                  icon: const Icon(Icons.add),
                  color: colorScheme.onSurface,
                  onPressed: onIncrement,
                ),
              ],
            ),
          ),
          AppGap.w12,

          // 🛒 زر إضافة للسلة
          Expanded(
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: colorScheme.primary,
                foregroundColor: colorScheme.onPrimary,
                padding: EdgeInsets.symmetric(vertical: 12.rH),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20.rW),
                ),
                elevation: 0,
              ),
              icon: Icon(Icons.shopping_bag_outlined, size: 18.rW),
              onPressed: () {
                final CartItemModel newItem = CartItemModel(
                  productId: product.productId,
                  name: product.name,
                  price: product.price,
                  imageUrl: product.imageUrl,
                  categoryName: product.category.name,
                  quantity: quantity,
                );
                BlocProvider.of<CartCubit>(context).addToCart(newItem);
                ToastHelper.showSuccess(
                  context,
                  message: 'تمت إضافة $quantity من "${product.name}" إلى السلة',
                  l10n: AppLocalizations.of(context)!,
                );
                GoRouter.of(context).pop();
              },
              label: Text(
                'أضف للسلة',
                style: AppTextStyle.textStyleTitleBold(
                  context,
                ).copyWith(color: colorScheme.onPrimary, fontSize: 14.rSp),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
