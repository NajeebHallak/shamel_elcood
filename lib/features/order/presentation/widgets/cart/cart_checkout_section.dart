import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:flutter/material.dart';

class CartCheckoutSection extends StatelessWidget {
  final double total;
  final VoidCallback onCheckout;
  final bool isEditing;

  const CartCheckoutSection({
    super.key,
    required this.total,
    required this.onCheckout,
    this.isEditing = false,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.rW, vertical: 16.rH),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.r24.rW)),
        border: Border(
          top: BorderSide(
            color: colorScheme.outlineVariant.withValues(alpha: 0.3),
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 15,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'المبلغ الإجمالي:',
                  style: AppTextStyle.textStyleTitleBold(context).copyWith(
                    fontSize: 16.rSp,
                    color: colorScheme.onSurface,
                  ),
                ),
                Text(
                  '${total.toStringAsFixed(2)} \$',
                  style: AppTextStyle.textStyleTitleBold(context).copyWith(
                    fontSize: 20.rSp,
                    color: colorScheme.primary,
                  ),
                ),
              ],
            ),
            AppGap.h16,
            SizedBox(
              width: double.infinity,
              height: 50.rH,
              child: FilledButton.icon(
                onPressed: onCheckout,
                icon: Icon(
                  isEditing ? Icons.check_circle_outline : Icons.shopping_bag_outlined,
                  size: 20.rSp,
                ),
                label: Text(
                  isEditing ? 'حفظ التعديلات على الطلب' : 'إتمام الطلب الآن',
                  style: AppTextStyle.textStyleTitleBold(context).copyWith(
                    color: colorScheme.onPrimary,
                    fontSize: 15.rSp,
                  ),
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: colorScheme.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: Consts.kBorderRadius,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
