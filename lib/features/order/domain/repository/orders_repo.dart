import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/features/order/data/model/order/order_model.dart';
import 'package:al_attrash/features/order/data/model/request/create_order_request.dart';
import 'package:al_attrash/features/order/data/model/request/update_order_request.dart';
import 'package:dartz/dartz.dart';

abstract class OrdersRepo {
  /// إنشاء سلة/طلب جديد (POST /carts)
  Future<Either<Failure, OrderModel>> addOrder(CreateOrderRequest request);

  /// تعديل سلة/طلب قائم (PUT /carts/:id)
  Future<Either<Failure, Unit>> updateOrder(
    int orderId,
    UpdateOrderRequest request,
  );

  /// جلب طلبات وسلات المستخدم (GET /carts/user/:userId)
  Future<Either<Failure, List<OrderModel>>> getOrdersByUserId({int? userId});

  /// جلب جميع السلات والطلبات (GET /carts)
  Future<Either<Failure, List<OrderModel>>> getAllOrders();

  /// حذف سلة/طلب (DELETE /carts/:id)
  Future<Either<Failure, Unit>> deleteOrder({required int orderId});
}
