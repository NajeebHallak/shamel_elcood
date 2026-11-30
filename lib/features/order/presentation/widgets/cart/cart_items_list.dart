import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/features/order/data/model/cart/cart_item_model.dart';
import 'package:al_attrash/features/order/presentation/cubit/cart/cart_cubit.dart';
import 'package:al_attrash/features/order/presentation/widgets/cart/cart_item_card.dart';
import 'package:flutter/material.dart';

class CartItemsList extends StatelessWidget {
  final List<CartItemModel> cartItems;
  final CartCubit cartCubit;

  const CartItemsList({
    super.key,
    required this.cartItems,
    required this.cartCubit,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 20.rW, vertical: 16.rH),
        itemCount: cartItems.length,
        separatorBuilder: (context, index) => AppGap.h16,
        itemBuilder: (context, index) {
          final item = cartItems[index];
          return CartItemCard(
            item: item,
            onRemove: () => cartCubit.removeFromCart(item.productId),
            onIncrement: () =>
                cartCubit.updateQuantity(item.productId, item.quantity + 1),
            onDecrement: () =>
                cartCubit.updateQuantity(item.productId, item.quantity - 1),
          );
        },
      ),
    );
  }
}
