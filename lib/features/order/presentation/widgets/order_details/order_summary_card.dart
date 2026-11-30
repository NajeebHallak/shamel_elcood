import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/features/order/data/model/order/order_model.dart';
import 'package:flutter/material.dart';

class OrderSummaryCard extends StatelessWidget {
  final OrderModel order;

  const OrderSummaryCard({super.key, required this.order});

  String _formatDate(String dateStr) {
    if (dateStr.isEmpty) return '';
    try {
      final dateTime = DateTime.parse(dateStr);
      return '${dateTime.year}-${dateTime.month.toString().padLeft(2, '0')}-${dateTime.day.toString().padLeft(2, '0')}';
    } catch (_) {
      if (dateStr.contains('T')) {
        return dateStr.split('T').first;
      }
      return dateStr;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final totalPieces = order.products.fold<int>(
      0,
      (sum, item) => sum + item.quantity,
    );

    return Container(
      padding: EdgeInsets.all(16.rW),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.r20.rW),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.3),
        ),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.03),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // 1️⃣ الهيدر: معرف الطلب وعدد القطع
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(8.rW),
                    decoration: BoxDecoration(
                      color: colorScheme.primaryContainer.withValues(alpha: 0.5),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.receipt_long_rounded,
                      size: 20.rSp,
                      color: colorScheme.primary,
                    ),
                  ),
                  AppGap.w8,
                  Text(
                    'الطلب #${order.id}',
                    style: AppTextStyle.textStyleTitleBold(
                      context,
                    ).copyWith(fontSize: 16.rSp),
                  ),
                ],
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 10.rW,
                  vertical: 4.rH,
                ),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer.withValues(alpha: 0.4),
                  borderRadius: BorderRadius.circular(AppRadius.r12.rW),
                  border: Border.all(
                    color: colorScheme.primary.withValues(alpha: 0.2),
                  ),
                ),
                child: Text(
                  '$totalPieces قطع',
                  style: AppTextStyle.textStylelabel(context).copyWith(
                    color: colorScheme.primary,
                    fontSize: 11.rSp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          AppGap.h12,

          Divider(
            height: 1,
            thickness: 1,
            color: colorScheme.outlineVariant.withValues(alpha: 0.3),
          ),

          AppGap.h12,

          // 2️⃣ التفاصيل: تاريخ الطلب وعدد الأصناف
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: _OrderInfoTile(
                  title: 'تاريخ الطلب',
                  value: _formatDate(order.date),
                  icon: Icons.calendar_today_rounded,
                ),
              ),
              AppGap.w12,
              Expanded(
                child: _OrderInfoTile(
                  title: 'إجمالي الأصناف',
                  value: '${order.products.length} أصناف',
                  icon: Icons.inventory_2_outlined,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _OrderInfoTile extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const _OrderInfoTile({
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(8.rW),
          decoration: BoxDecoration(
            color: colorScheme.primaryContainer.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(AppRadius.r12.rW),
          ),
          child: Icon(icon, size: 18.rSp, color: colorScheme.primary),
        ),
        AppGap.w10,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTextStyle.textStylelabel(context).copyWith(
                  color: colorScheme.onSurfaceVariant,
                  fontSize: 11.rSp,
                ),
              ),
              Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyle.textStyleTitleBold(
                  context,
                ).copyWith(fontSize: 13.rSp),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
