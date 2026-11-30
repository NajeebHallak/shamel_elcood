import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/utils/toast_helper.dart';
import 'package:al_attrash/core/wigets/custom_shimmer.dart';
import 'package:al_attrash/core/wigets/custom_empty_widget.dart';
import 'package:al_attrash/core/wigets/custom_error_widget.dart';
import 'package:al_attrash/features/order/presentation/cubit/get_orders/get_orders_cubit.dart';
import 'package:al_attrash/features/order/presentation/cubit/manage_order/manage_order_cubit.dart';
import 'package:al_attrash/features/order/presentation/widgets/my_orders/order_card_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class MyOrdersListView extends StatelessWidget {
  const MyOrdersListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<ManageOrderCubit, ManageOrderState>(
      listener: (context, state) {
        final l10n = AppLocalizations.of(context)!;
        if (state is DeleteOrderSuccess) {
          ToastHelper.showSuccess(
            context,
            message: 'تم حذف الطلب بنجاح',
            l10n: l10n,
          );
          // تحديث قائمة الطلبات بعد الحذف
          BlocProvider.of<GetOrdersCubit>(context).getUserOrders();
        } else if (state is DeleteOrderFailure) {
          ToastHelper.showError(
            context,
            message: state.errorMessage,
            l10n: l10n,
          );
        }
      },
      child: BlocBuilder<GetOrdersCubit, GetOrdersState>(
        builder: (context, state) {
          if (state is GetOrdersLoadingState) {
            return const CustomOrdersListShimmer();
          } else if (state is GetOrdersFailureState) {
            return CustomErrorWidget(
              errorMessage: state.errorMessage,
              onPressed: () {
                BlocProvider.of<GetOrdersCubit>(context).getUserOrders();
              },
            );
          } else if (state is GetOrdersSuccessState) {
            final orders = state.orders;
            if (orders.isEmpty) {
              return CustomEmptyWidget(
                onPressed: () {
                  GoRouter.of(context).pop();
                },
                icon: Icons.receipt_long_outlined,
                title: 'سجل الطلبات فارغ!',
                subTitle:
                    'لم تقم بإجراء أي طلبات حتى الآن. استكشف منتجاتنا المميزة وابدأ رحلة التسوق اليوم!',
                iconText: 'استكشف المنتجات الآن',
                iconInBotton: const Icon(Icons.storefront_outlined),
              );
            }
            return ListView.separated(
              padding: Consts.kPadding,
              itemCount: orders.length,
              separatorBuilder: (context, index) => AppGap.h12,
              itemBuilder: (context, index) {
                return OrderCardItem(
                  orderModel: orders[index],
                  orderNumber: index,
                );
              },
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
