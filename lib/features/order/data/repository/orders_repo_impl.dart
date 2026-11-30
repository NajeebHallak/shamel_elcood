import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/core/services/api_server_elcood.dart';
import 'package:al_attrash/core/services/cache_helper.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/features/order/data/model/order/order_item_model.dart';
import 'package:al_attrash/features/order/data/model/order/order_model.dart';
import 'package:al_attrash/features/order/data/model/request/create_order_request.dart';
import 'package:al_attrash/features/order/data/model/request/update_order_request.dart';
import 'package:al_attrash/features/order/domain/repository/orders_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class OrdersRepoImpl implements OrdersRepo {
  final ApiServerElcood apiServer;

  OrdersRepoImpl(this.apiServer);

  String get _token => CacheHelper.getData(key: Consts.kTheToken) ?? '';

  int get _userId {
    final rawData = CacheHelper.getData(key: Consts.kTheUserId);
    if (rawData == null) return 1; // الافتراضي في FakeStoreAPI هو المستخدم 1
    if (rawData is String) {
      final parsed = int.tryParse(rawData);
      return (parsed != null && parsed > 0) ? parsed : 1;
    }
    if (rawData is int && rawData > 0) {
      return rawData;
    }
    return 1;
  }

  @override
  Future<Either<Failure, OrderModel>> addOrder(
    CreateOrderRequest request,
  ) async {
    try {
      final finalRequest = request.copyWith(
        userId: (request.userId != null && request.userId! > 0)
            ? request.userId!
            : _userId,
      );

      final response = await apiServer.post(
        endpoint: 'carts',
        body: finalRequest.toJson(),
        token: _token,
      );

      if (response is Map<String, dynamic>) {
        final order = OrderModel.fromJson(response);
        return right(order);
      }

      return right(
        OrderModel(
          id: DateTime.now().millisecondsSinceEpoch % 10000,
          userId: finalRequest.userId ?? 1,
          date: finalRequest.date,
          products: finalRequest.products
              .map(
                (p) => OrderItemModel(
                  productId: p.productId,
                  quantity: p.quantity,
                  unitPrice: p.unitPrice,
                ),
              )
              .toList(),
          totalAmount: finalRequest.totalAmount,
        ),
      );
    } on DioException catch (e) {
      return left(ServerFailure.fromDioError(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<OrderModel>>> getOrdersByUserId({
    int? userId,
  }) async {
    try {
      final targetUserId = (userId != null && userId > 0) ? userId : _userId;

      final response = await apiServer.get(
        endpoint: 'carts/user/$targetUserId',
        token: _token,
      );

      if (response == null) return right([]);

      List<dynamic> listData = [];
      if (response is List) {
        listData = response;
      } else if (response is Map && response['data'] is List) {
        listData = response['data'];
      } else {
        return right([]);
      }

      final List<OrderModel> orders = listData
          .map((e) => OrderModel.fromJson(e as Map<String, dynamic>))
          .toList();

      return right(orders);
    } on DioException catch (e) {
      if (e.response?.statusCode == 404 || e.response?.statusCode == 204) {
        return right([]);
      }
      return left(ServerFailure.fromDioError(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<OrderModel>>> getAllOrders() async {
    try {
      final response = await apiServer.get(
        endpoint: 'carts',
        token: _token,
      );

      if (response == null) return right([]);

      List<dynamic> listData = [];
      if (response is List) {
        listData = response;
      } else if (response is Map && response['data'] is List) {
        listData = response['data'];
      } else {
        return right([]);
      }

      final List<OrderModel> orders = listData
          .map((e) => OrderModel.fromJson(e as Map<String, dynamic>))
          .toList();

      return right(orders);
    } on DioException catch (e) {
      return left(ServerFailure.fromDioError(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> updateOrder(
    int orderId,
    UpdateOrderRequest request,
  ) async {
    try {
      final finalRequest = request.copyWith(
        userId: request.userId > 0 ? request.userId : _userId,
      );

      await apiServer.put(
        endpoint: 'carts/$orderId',
        body: finalRequest.toJson(),
        token: _token,
      );

      return right(unit);
    } on DioException catch (error) {
      return left(ServerFailure.fromDioError(error));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteOrder({required int orderId}) async {
    try {
      await apiServer.delete(
        endpoint: 'carts/$orderId',
        token: _token,
      );
      return right(unit);
    } on DioException catch (error) {
      return left(ServerFailure.fromDioError(error));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }
}
