import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/features/order/data/model/order/order_item_model.dart';
import 'package:al_attrash/features/order/data/model/order/order_model.dart';
import 'package:al_attrash/features/order/presentation/widgets/order_details/order_item_card.dart';
import 'package:al_attrash/features/order/presentation/widgets/order_details/order_payment_summary.dart';
import 'package:al_attrash/features/order/presentation/widgets/order_details/order_summary_card.dart';
import 'package:flutter/material.dart';

class OrderDetailsBody extends StatelessWidget {
  const OrderDetailsBody({super.key, required this.order});

  final OrderModel order;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: Consts.kPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. كارت ملخص الطلب
          OrderSummaryCard(order: order),
          AppGap.h20,

          // 2. عنوان قائمة المنتجات
          _OrderItemsHeader(itemCount: order.orderItems.length),
          AppGap.h12,

          // 3. المنتجات
          _OrderItemsList(orderItems: order.orderItems),

          if (order.totalAmount > 0) ...[
            AppGap.h20,
            // 4. ملخص الفاتورة والحساب
            OrderPaymentSummary(totalAmount: order.totalAmount),
          ],
          AppGap.h24,
        ],
      ),
    );
  }
}

class _OrderItemsHeader extends StatelessWidget {
  final int itemCount;

  const _OrderItemsHeader({required this.itemCount});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'المنتجات المطلوبة',
          style: AppTextStyle.textStyleTitleBold(
            context,
          ).copyWith(fontSize: 16.rSp),
        ),
        Text(
          '$itemCount عناصر',
          style: AppTextStyle.textStylelabel(
            context,
          ).copyWith(
            color: colorScheme.primary,
            fontWeight: FontWeight.bold,
            fontSize: 12.rSp,
          ),
        ),
      ],
    );
  }
}

class _OrderItemsList extends StatelessWidget {
  final List<OrderItemModel> orderItems;

  const _OrderItemsList({required this.orderItems});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: orderItems.length,
      separatorBuilder: (context, index) => AppGap.h12,
      itemBuilder: (context, index) {
        return OrderItemCard(item: orderItems[index]);
      },
    );
  }
}
