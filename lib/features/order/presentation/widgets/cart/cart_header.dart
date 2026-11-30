import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/features/order/presentation/cubit/cart/cart_cubit.dart';
import 'package:flutter/material.dart';

class CartHeader extends StatelessWidget {
  final ColorScheme colorScheme;
  final CartCubit cartCubit;

  const CartHeader({
    super.key,
    required this.colorScheme,
    required this.cartCubit,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.rW, vertical: 12.rH),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'سلة المشتريات',
            style: AppTextStyle.textStyleTitleBold(
              context,
            ).copyWith(fontSize: 22.rSp),
          ),
          IconButton(
            tooltip: 'تفريغ السلة',
            icon: Icon(Icons.delete_sweep_outlined, color: colorScheme.error),
            onPressed: () {
              cartCubit.clearCart();
            },
          ),
        ],
      ),
    );
  }
}
