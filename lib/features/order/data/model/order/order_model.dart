import 'package:al_attrash/features/order/data/model/order/order_item_model.dart';

class OrderModel {
  final int id;
  final int userId;
  final String date;
  final List<OrderItemModel> products;
  final double totalAmount;

  OrderModel({
    required this.id,
    required this.userId,
    required this.date,
    required this.products,
    double? totalAmount,
  }) : totalAmount = totalAmount ??
            products.fold(
              0.0,
              (sum, item) => sum + (item.unitPrice > 0 ? item.totalPrice : 0.0),
            );

  // Getters للتوافق مع باقي شاشات التطبيق
  List<OrderItemModel> get orderItems => products;
  String get createdAt => date;
  String get userName => 'مستخدم #$userId';

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    List<OrderItemModel> parsedItems = [];

    // في FakeStoreAPI تأتي المنتجات تحت مسمى 'products'
    if (json['products'] != null && json['products'] is List) {
      parsedItems = (json['products'] as List)
          .map((e) => OrderItemModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } else if (json['orderItems'] != null && json['orderItems'] is List) {
      parsedItems = (json['orderItems'] as List)
          .map((e) => OrderItemModel.fromJson(e as Map<String, dynamic>))
          .toList();
    }

    final double total = (json['totalAmount'] as num?)?.toDouble() ??
        parsedItems.fold(
          0.0,
          (sum, item) => sum + (item.unitPrice > 0 ? item.totalPrice : 0.0),
        );

    return OrderModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      userId: (json['userId'] as num?)?.toInt() ??
          (json['user_ID'] as num?)?.toInt() ??
          0,
      date: (json['date'] as String?) ??
          (json['createdAt'] as String?) ??
          DateTime.now().toIso8601String(),
      products: parsedItems,
      totalAmount: total,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'userId': userId,
    'date': date,
    'products': products.map((e) => e.toJson()).toList(),
  };
}
