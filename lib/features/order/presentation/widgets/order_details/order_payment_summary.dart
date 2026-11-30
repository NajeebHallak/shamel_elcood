import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:flutter/material.dart';

class OrderPaymentSummary extends StatelessWidget {
  final double totalAmount;

  const OrderPaymentSummary({super.key, required this.totalAmount});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsets.all(16.rW),
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(AppRadius.r20.rW),
        border: Border.all(color: colorScheme.primary.withValues(alpha: 0.2)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'المجموع الكلي للطلب',
            style: AppTextStyle.textStyleTitleBold(
              context,
            ).copyWith(fontSize: 15.rSp),
          ),
          Text(
            '${totalAmount.toStringAsFixed(2)} \$',
            style: AppTextStyle.textStyleTitleBold(
              context,
            ).copyWith(color: colorScheme.primary, fontSize: 18.rSp),
          ),
        ],
      ),
    );
  }
}
