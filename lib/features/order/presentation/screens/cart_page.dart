import 'package:al_attrash/core/utils/server_locator_get_it.dart';
import 'package:al_attrash/features/order/data/repository/orders_repo_impl.dart';
import 'package:al_attrash/features/order/presentation/cubit/manage_order/manage_order_cubit.dart';
import 'package:al_attrash/features/order/presentation/widgets/cart/cart_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ManageOrderCubit(getIt.get<OrdersRepoImpl>()),
      child: const CartBody(),
    );
  }
}
