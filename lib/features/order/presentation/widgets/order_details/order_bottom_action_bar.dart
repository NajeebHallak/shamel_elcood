import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/features/order/data/model/order/order_model.dart';
import 'package:al_attrash/features/order/presentation/cubit/cart/cart_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class OrderBottomActionBar extends StatelessWidget {
  final OrderModel order;
  const OrderBottomActionBar({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.rW, vertical: 12.rH),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.r24.rW),
        ),
        border: Border(
          top: BorderSide(
            color: colorScheme.outlineVariant.withValues(alpha: 0.3),
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 15,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: SizedBox(
          width: double.infinity,
          height: 50.rH,
          child: FilledButton.icon(
            onPressed: () {
              // شحن السلة ببيانات الطلب للتعديل
              BlocProvider.of<CartCubit>(context).loadOrderForEditing(order);
              GoRouter.of(context).pop();
            },
            icon: Icon(Icons.edit_note_rounded, size: 22.rSp),
            label: Text(
              'تعديل محتويات الطلب في السلة',
              style: AppTextStyle.textStyleTitleBold(context).copyWith(
                color: colorScheme.onPrimary,
                fontSize: 15.rSp,
              ),
            ),
            style: FilledButton.styleFrom(
              backgroundColor: colorScheme.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.r16.rW),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
