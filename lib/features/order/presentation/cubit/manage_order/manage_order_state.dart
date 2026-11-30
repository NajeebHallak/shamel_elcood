part of 'manage_order_cubit.dart';

@immutable
abstract class ManageOrderState {}

class ManageOrderInitial extends ManageOrderState {}

// 🟢 حالات إنشاء الطلب (Add Order)
class AddOrderLoading extends ManageOrderState {}

class AddOrderSuccess extends ManageOrderState {
  final OrderModel order;
  AddOrderSuccess(this.order);
}

class AddOrderFailure extends ManageOrderState {
  final String errorMessage;
  AddOrderFailure(this.errorMessage);
}

// 🟡 حالات تعديل الطلب (Update Order)
class UpdateOrderLoading extends ManageOrderState {}

class UpdateOrderSuccess extends ManageOrderState {}

class UpdateOrderFailure extends ManageOrderState {
  final String errorMessage;
  UpdateOrderFailure(this.errorMessage);
}

// 🔴 حالات حذف الطلب (Delete Order)
class DeleteOrderLoading extends ManageOrderState {}

class DeleteOrderSuccess extends ManageOrderState {
  final int? orderId;
  DeleteOrderSuccess({this.orderId});
}

class DeleteOrderFailure extends ManageOrderState {
  final String errorMessage;
  DeleteOrderFailure(this.errorMessage);
}
