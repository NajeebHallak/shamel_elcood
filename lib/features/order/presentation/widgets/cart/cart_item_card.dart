import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/features/order/data/model/cart/cart_item_model.dart';
import 'package:flutter/material.dart';

class CartItemCard extends StatelessWidget {
  final CartItemModel item;
  final VoidCallback onRemove;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  const CartItemCard({
    super.key,
    required this.item,
    required this.onRemove,
    required this.onIncrement,
    required this.onDecrement,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsets.all(12.rW),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.r16.rW),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.5),
        ),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // صورة المنتج مع معالجة الأبعاد والأخطاء
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.r12.rW),
            child: Container(
              width: 75.rW,
              height: 75.rW,
              color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
              padding: EdgeInsets.all(4.rW),
              child: Image.network(
                item.imageUrl,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: colorScheme.surfaceContainerHighest,
                  child: Icon(
                    Icons.image_not_supported_outlined,
                    color: colorScheme.outline,
                    size: 24.rSp,
                  ),
                ),
              ),
            ),
          ),
          AppGap.w12,

          // تفاصيل المنتج والكمية
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // الاسم وزر الإزالة
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        item.name,
                        style: AppTextStyle.textStyleTitleBold(
                          context,
                        ).copyWith(fontSize: 15.rSp),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    AppGap.w8,
                    InkWell(
                      onTap: onRemove,
                      borderRadius: BorderRadius.circular(AppRadius.r4.rW),
                      child: Padding(
                        padding: EdgeInsets.all(2.rW),
                        child: Icon(
                          Icons.close,
                          size: 18.rSp,
                          color: colorScheme.outline,
                        ),
                      ),
                    ),
                  ],
                ),
                if (item.categoryName.isNotEmpty) ...[
                  AppGap.h4,
                  Text(
                    item.categoryName,
                    style: AppTextStyle.textStylelabel(context).copyWith(
                      color: colorScheme.onSurfaceVariant,
                      fontSize: 12.rSp,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
                AppGap.h12,

                // السعر وأزرار التحكم بالكمية
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        '${item.price.toStringAsFixed(2)} \$',
                        style: AppTextStyle.textStyleTitleBold(context).copyWith(
                          color: colorScheme.primary,
                          fontSize: 15.rSp,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    AppGap.w8,

                    // أزرار التحكم بالكمية
                    Container(
                      height: 32.rH,
                      padding: EdgeInsets.symmetric(horizontal: 4.rW),
                      decoration: BoxDecoration(
                        color: colorScheme.surfaceContainerHighest.withValues(
                          alpha: 0.5,
                        ),
                        borderRadius: BorderRadius.circular(AppRadius.r16.rW),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            padding: EdgeInsets.zero,
                            constraints: BoxConstraints(
                              minWidth: 28.rW,
                              minHeight: 28.rH,
                            ),
                            iconSize: 16.rSp,
                            icon: const Icon(Icons.remove),
                            color: colorScheme.onSurface,
                            onPressed: onDecrement,
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 4.rW),
                            child: Text(
                              '${item.quantity}',
                              style: AppTextStyle.textStyleTitleBold(
                                context,
                              ).copyWith(fontSize: 14.rSp),
                            ),
                          ),
                          IconButton(
                            padding: EdgeInsets.zero,
                            constraints: BoxConstraints(
                              minWidth: 28.rW,
                              minHeight: 28.rH,
                            ),
                            iconSize: 16.rSp,
                            icon: const Icon(Icons.add),
                            color: colorScheme.onSurface,
                            onPressed: onIncrement,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
