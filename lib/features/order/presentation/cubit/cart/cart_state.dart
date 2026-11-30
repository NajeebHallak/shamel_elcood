part of 'cart_cubit.dart';

@immutable
abstract class CartState {}

class CartInitial extends CartState {}

class CartUpdatedState extends CartState {
  final List<CartItemModel> cartItems;
  final double totalPrice;

  CartUpdatedState({required this.cartItems, required this.totalPrice});
}
