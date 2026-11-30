part of 'get_orders_cubit.dart';

@immutable
abstract class GetOrdersState {}

class GetUserOrdersInitialState extends GetOrdersState {}

class GetOrdersLoadingState extends GetOrdersState {}

class GetOrdersSuccessState extends GetOrdersState {
  final List<OrderModel> orders;
  GetOrdersSuccessState(this.orders);
}

class GetOrdersFailureState extends GetOrdersState {
  final String errorMessage;
  GetOrdersFailureState(this.errorMessage);
}
