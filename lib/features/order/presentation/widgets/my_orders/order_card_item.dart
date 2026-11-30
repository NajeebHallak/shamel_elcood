import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/router/app_page_name.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/confirm_delete_dialog.dart';
import 'package:al_attrash/features/order/data/model/order/order_model.dart';
import 'package:al_attrash/features/order/presentation/cubit/manage_order/manage_order_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// 💳 البطاقة الرئيسية لعرض الطلب
class OrderCardItem extends StatelessWidget {
  final OrderModel orderModel;
  final int orderNumber;

  const OrderCardItem({
    super.key,
    required this.orderModel,
    required this.orderNumber,
  });

  String _formatDate(String rawDate) {
    if (rawDate.isEmpty) return '';
    try {
      final dateTime = DateTime.parse(rawDate);
      return '${dateTime.year}-${dateTime.month.toString().padLeft(2, '0')}-${dateTime.day.toString().padLeft(2, '0')}';
    } catch (_) {
      if (rawDate.contains('T')) {
        return rawDate.split('T').first;
      }
      return rawDate;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      margin: EdgeInsets.symmetric(vertical: 8.rH),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.r20.rW),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.5),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.04),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.r20.rW),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              GoRouter.of(context).push(
                AppPageName.OrderDetailsPage,
                extra: orderModel,
              );
            },
            child: Stack(
              children: [
                // 🌟 الشريط الجانبي الملون
                Positioned(
                  top: 0,
                  bottom: 0,
                  right: 0,
                  child: Container(
                    width: 5.rW,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          colorScheme.primary,
                          colorScheme.primary.withValues(alpha: 0.3),
                        ],
                      ),
                    ),
                  ),
                ),

                Padding(
                  padding: EdgeInsets.fromLTRB(16.rW, 16.rH, 20.rW, 12.rH),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 1️⃣ الهيدر (رقم الطلب وزر الحذف)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                Container(
                                  padding: EdgeInsets.all(7.rW),
                                  decoration: BoxDecoration(
                                    color: colorScheme.primaryContainer
                                        .withValues(alpha: 0.5),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.receipt_long_rounded,
                                    size: 18.rSp,
                                    color: colorScheme.primary,
                                  ),
                                ),
                                AppGap.w8,
                                Expanded(
                                  child: Text(
                                    'الطلب رقم #${orderModel.id}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppTextStyle.textStyleTitleBold(
                                      context,
                                    ).copyWith(
                                      fontSize: 14.rSp,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          AppGap.w6,

                          // 🗑️ زر حذف الطلب
                          InkWell(
                            onTap: () {
                              ConfirmDeleteDialog.show(
                                context,
                                content:
                                    'هل أنت متأكد من رغبتك في حذف هذا الطلب؟ لا يمكنك التراجع عن هذه الخطوة.',
                                onConfirm: () {
                                  BlocProvider.of<ManageOrderCubit>(
                                    context,
                                  ).deleteOrder(orderId: orderModel.id);
                                  GoRouter.of(context).pop();
                                },
                              );
                            },
                            borderRadius: BorderRadius.circular(
                              AppRadius.r8.rW,
                            ),
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 8.rW,
                                vertical: 4.rH,
                              ),
                              decoration: BoxDecoration(
                                color: colorScheme.errorContainer.withValues(
                                  alpha: 0.4,
                                ),
                                borderRadius: BorderRadius.circular(
                                  AppRadius.r8.rW,
                                ),
                                border: Border.all(
                                  color: colorScheme.error.withValues(
                                    alpha: 0.3,
                                  ),
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.delete_outline_rounded,
                                    size: 14.rSp,
                                    color: colorScheme.error,
                                  ),
                                  AppGap.w2,
                                  Text(
                                    'حذف',
                                    style: AppTextStyle.textStylelabel(
                                      context,
                                    ).copyWith(
                                      fontSize: 10.rSp,
                                      color: colorScheme.error,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),

                      AppGap.h12,

                      Divider(
                        height: 1,
                        thickness: 1,
                        color: colorScheme.outlineVariant.withValues(
                          alpha: 0.3,
                        ),
                      ),

                      AppGap.h12,

                      // 2️⃣ المحتوى (التفاصيل والمنتجات)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _OrderInfoRow(
                                  icon: Icons.calendar_today_outlined,
                                  title: 'تاريخ الطلب: ',
                                  value: _formatDate(orderModel.date),
                                ),
                                AppGap.h8,
                                _OrderInfoRow(
                                  icon: Icons.inventory_2_outlined,
                                  title: 'إجمالي المنتجات: ',
                                  value:
                                      '${orderModel.products.length} منتجات',
                                ),
                              ],
                            ),
                          ),

                          AppGap.w12,

                          // كبسولة السعر أو عدد القطع
                          _OrderPriceBadge(
                            amount: orderModel.totalAmount > 0
                                ? '${orderModel.totalAmount.toStringAsFixed(2)} \$'
                                : '${orderModel.products.fold<int>(0, (sum, i) => sum + i.quantity)} قطع',
                            label: orderModel.totalAmount > 0
                                ? 'المبلغ الكلي'
                                : 'إجمالي القطع',
                          ),
                        ],
                      ),

                      AppGap.h12,

                      // 3️⃣ الشريط السفلي للتفاصيل
                      const _OrderCardFooter(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OrderInfoRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _OrderInfoRow({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: 15.rSp,
          color: colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
        ),
        AppGap.w6,
        Expanded(
          child: RichText(
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            text: TextSpan(
              style: AppTextStyle.textStylelabel(
                context,
              ).copyWith(fontSize: 11.rSp, color: colorScheme.onSurfaceVariant),
              children: [
                TextSpan(
                  text: title,
                  style: const TextStyle(fontWeight: FontWeight.normal),
                ),
                TextSpan(
                  text: value,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _OrderPriceBadge extends StatelessWidget {
  final String amount;
  final String label;

  const _OrderPriceBadge({required this.amount, required this.label});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.rW, vertical: 6.rH),
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(AppRadius.r12.rW),
        border: Border.all(color: colorScheme.primary.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            label,
            style: AppTextStyle.textStylelabel(context).copyWith(
              fontSize: 9.rSp,
              color: colorScheme.onPrimaryContainer.withValues(alpha: 0.8),
              fontWeight: FontWeight.w600,
            ),
          ),
          2.hGap,
          Text(
            amount,
            style: AppTextStyle.textStyleTitleBold(context).copyWith(
              fontSize: 14.rSp,
              color: colorScheme.onPrimaryContainer,
              height: 1.1,
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderCardFooter extends StatelessWidget {
  const _OrderCardFooter();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.rW, vertical: 6.rH),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(AppRadius.r8.rW),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'عرض تفاصيل الطلب',
            style: AppTextStyle.textStylelabel(context).copyWith(
              fontSize: 11.rSp,
              color: colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
          Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 12.rSp,
            color: colorScheme.primary,
          ),
        ],
      ),
    );
  }
}
