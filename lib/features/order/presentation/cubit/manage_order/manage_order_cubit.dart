import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/features/order/data/model/order/order_model.dart';
import 'package:al_attrash/features/order/data/model/request/create_order_request.dart';
import 'package:al_attrash/features/order/data/model/request/update_order_request.dart';
import 'package:al_attrash/features/order/domain/repository/orders_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:meta/meta.dart';

part 'manage_order_state.dart';

class ManageOrderCubit extends Cubit<ManageOrderState> {
  final OrdersRepo ordersRepo;

  ManageOrderCubit(this.ordersRepo) : super(ManageOrderInitial());

  /// 🟢 إنشاء طلب جديد (POST /carts)
  Future<void> addOrder(CreateOrderRequest request) async {
    emit(AddOrderLoading());
    final Either<Failure, OrderModel> result = await ordersRepo.addOrder(
      request,
    );
    if (isClosed) return;
    result.fold(
      (failure) => emit(AddOrderFailure(failure.errorMassage)),
      (order) => emit(AddOrderSuccess(order)),
    );
  }

  /// 🟡 تعديل طلب قائم (PUT /carts/:id)
  Future<void> updateOrder(int orderId, UpdateOrderRequest request) async {
    emit(UpdateOrderLoading());
    final Either<Failure, Unit> result = await ordersRepo.updateOrder(
      orderId,
      request,
    );
    if (isClosed) return;
    result.fold(
      (failure) => emit(UpdateOrderFailure(failure.errorMassage)),
      (_) => emit(UpdateOrderSuccess()),
    );
  }

  /// 🔴 حذف طلب (DELETE /carts/:id)
  Future<void> deleteOrder({required int orderId}) async {
    emit(DeleteOrderLoading());
    final Either<Failure, Unit> result = await ordersRepo.deleteOrder(
      orderId: orderId,
    );
    if (isClosed) return;
    result.fold(
      (failure) => emit(DeleteOrderFailure(failure.errorMassage)),
      (_) => emit(DeleteOrderSuccess(orderId: orderId)),
    );
  }
}
