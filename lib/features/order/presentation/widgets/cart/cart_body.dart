import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/router/app_page_name.dart';
import 'package:al_attrash/core/utils/toast_helper.dart';
import 'package:al_attrash/core/wigets/custom_empty_widget.dart';
import 'package:al_attrash/features/order/data/model/request/create_order_request.dart';
import 'package:al_attrash/features/order/data/model/request/update_order_request.dart';
import 'package:al_attrash/features/order/presentation/cubit/cart/cart_cubit.dart';
import 'package:al_attrash/features/order/presentation/cubit/manage_order/manage_order_cubit.dart';
import 'package:al_attrash/features/order/presentation/widgets/cart/cart_checkout_section.dart';
import 'package:al_attrash/features/order/presentation/widgets/cart/cart_header.dart';
import 'package:al_attrash/features/order/presentation/widgets/cart/cart_items_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class CartBody extends StatelessWidget {
  const CartBody({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return BlocListener<ManageOrderCubit, ManageOrderState>(
      listener: (context, state) {
        final l10n = AppLocalizations.of(context)!;
        if (state is AddOrderSuccess) {
          ToastHelper.showSuccess(
            context,
            message: 'تم إضافة الطلب بنجاح',
            l10n: l10n,
          );
          BlocProvider.of<CartCubit>(context).clearCart();
          GoRouter.of(
            context,
          ).push(AppPageName.OrderDetailsPage, extra: state.order);
        } else if (state is UpdateOrderSuccess) {
          ToastHelper.showSuccess(
            context,
            message: 'تم تعديل الطلب بنجاح',
            l10n: l10n,
          );
          BlocProvider.of<CartCubit>(context).clearCart();
          GoRouter.of(context).push(AppPageName.MyOrdersPage);
        } else if (state is AddOrderFailure) {
          ToastHelper.showError(
            context,
            message: state.errorMessage,
            l10n: l10n,
          );
        } else if (state is UpdateOrderFailure) {
          ToastHelper.showError(
            context,
            message: state.errorMessage,
            l10n: l10n,
          );
        }
      },
      child: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          final cartCubit = BlocProvider.of<CartCubit>(context);
          final cartItems = cartCubit.cartItems;

          if (cartItems.isEmpty) {
            return Center(
              child: CustomEmptyWidget(
                icon: Icons.shopping_cart_outlined,
                title: 'سلتك فارغة!',
                subTitle:
                    'أضف بعض المنتجات الرائعة لتبدأ التسوق، أو استعرض طلباتك السابقة',
                iconText: 'عرض طلباتي',
                iconInBotton: const Icon(Icons.receipt_long_outlined),
                onPressed: () {
                  GoRouter.of(context).push(AppPageName.MyOrdersPage);
                },
              ),
            );
          }

          final total = cartCubit.totalCartPrice;
          final isEditing = cartCubit.editingOrderId != null;

          return Column(
            children: [
              CartHeader(colorScheme: colorScheme, cartCubit: cartCubit),
              CartItemsList(cartItems: cartItems, cartCubit: cartCubit),
              CartCheckoutSection(
                total: total,
                isEditing: isEditing,
                onCheckout: () {
                  if (isEditing) {
                    final orderId = cartCubit.editingOrderId;
                    if (orderId != null) {
                      final updateItems = cartItems.map((item) {
                        return UpdateOrderItemRequest(
                          id: item.productId,
                          orderId: orderId,
                          productId: item.productId,
                          quantity: item.quantity,
                          unitPrice: item.price,
                        );
                      }).toList();

                      final updateOrderRequest = UpdateOrderRequest(
                        id: orderId,
                        userId: cartCubit.editingUserId ?? 1,
                        totalAmount: total,
                        orderItems: updateItems,
                      );

                      BlocProvider.of<ManageOrderCubit>(
                        context,
                      ).updateOrder(orderId, updateOrderRequest);
                    }
                  } else {
                    final orderItems = cartItems.map((item) {
                      return CreateOrderItemRequest(
                        productId: item.productId,
                        quantity: item.quantity,
                        unitPrice: item.price,
                      );
                    }).toList();

                    final createOrderRequest = CreateOrderRequest(
                      totalAmount: total,
                      orderItems: orderItems,
                    );

                    BlocProvider.of<ManageOrderCubit>(
                      context,
                    ).addOrder(createOrderRequest);
                  }
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
