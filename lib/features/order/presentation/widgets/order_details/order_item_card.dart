import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/features/order/data/model/order/order_item_model.dart';
import 'package:flutter/material.dart';

class OrderItemCard extends StatelessWidget {
  final OrderItemModel item;

  const OrderItemCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsets.all(12.rW),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.r16.rW),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.4),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // صورة المنتج
          _ProductImage(imageUrl: item.productImage),
          AppGap.w12,

          // اسم المنتج وكميته
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.productName,
                  style: AppTextStyle.textStyleTitleBold(
                    context,
                  ).copyWith(fontSize: 14.rSp),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                AppGap.h6,
                _QuantityBadge(quantity: item.quantity),
              ],
            ),
          ),

          // السعر إن توفر
          if (item.unitPrice > 0)
            _PriceColumn(unitPrice: item.unitPrice, totalPrice: item.totalPrice),
        ],
      ),
    );
  }
}

class _ProductImage extends StatelessWidget {
  final String? imageUrl;

  const _ProductImage({this.imageUrl});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.r12.rW),
      child: Container(
        width: 70.rW,
        height: 70.rW,
        color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
        padding: EdgeInsets.all(4.rW),
        child: Image.network(
          imageUrl ?? '',
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) => SizedBox(
            width: 70.rW,
            height: 70.rW,
            child: Icon(
              Icons.image_not_supported_outlined,
              color: colorScheme.outline,
              size: 22.rSp,
            ),
          ),
        ),
      ),
    );
  }
}

class _QuantityBadge extends StatelessWidget {
  final int quantity;

  const _QuantityBadge({required this.quantity});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.rW, vertical: 3.rH),
      decoration: BoxDecoration(
        color: colorScheme.secondaryContainer.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(AppRadius.r8.rW),
      ),
      child: Text(
        'الكمية: $quantity',
        style: AppTextStyle.textStylelabel(context).copyWith(
          color: colorScheme.onSecondaryContainer,
          fontWeight: FontWeight.bold,
          fontSize: 11.rSp,
        ),
      ),
    );
  }
}

class _PriceColumn extends StatelessWidget {
  final double unitPrice;
  final double totalPrice;

  const _PriceColumn({required this.unitPrice, required this.totalPrice});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          '${unitPrice.toStringAsFixed(2)} \$',
          style: AppTextStyle.textStylelabel(context).copyWith(
            color: colorScheme.outline,
            decoration: TextDecoration.none,
            fontSize: 11.rSp,
          ),
        ),
        AppGap.h2,
        Text(
          '${totalPrice.toStringAsFixed(2)} \$',
          style: AppTextStyle.textStyleTitleBold(
            context,
          ).copyWith(color: colorScheme.primary, fontSize: 14.rSp),
        ),
      ],
    );
  }
}
