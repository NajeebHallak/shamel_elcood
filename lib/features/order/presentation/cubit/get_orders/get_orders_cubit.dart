import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/features/order/data/model/order/order_model.dart';
import 'package:al_attrash/features/order/domain/repository/orders_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:meta/meta.dart';

part 'get_orders_state.dart.dart';

class GetOrdersCubit extends Cubit<GetOrdersState> {
  final OrdersRepo ordersRepo;

  GetOrdersCubit(this.ordersRepo) : super(GetUserOrdersInitialState());

  Future<void> getUserOrders() async {
    if (isClosed) return;
    emit(GetOrdersLoadingState());

    Either<Failure, List<OrderModel>> result = await ordersRepo
        .getOrdersByUserId();
    if (isClosed) return;
    result.fold(
      (failure) {
        if (!isClosed) emit(GetOrdersFailureState(failure.errorMassage));
      },
      (orders) {
        if (!isClosed) emit(GetOrdersSuccessState(orders));
      },
    );
  }

  /// جلب كل الطلبات (للآدمن / المسؤول)

  Future<void> getAllOrders() async {
    if (isClosed) return;
    emit(GetOrdersLoadingState());

    Either<Failure, List<OrderModel>> result = await ordersRepo.getAllOrders();

    if (isClosed) return;
    result.fold(
      (failure) {
        if (!isClosed) emit(GetOrdersFailureState(failure.errorMassage));
      },
      (orders) {
        if (!isClosed) emit(GetOrdersSuccessState(orders));
      },
    );
  }
}
