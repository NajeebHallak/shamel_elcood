class UpdateOrderRequest {
  final int id;
  final int userId;
  final String date;
  final List<UpdateOrderItemRequest> products;
  final double totalAmount;

  UpdateOrderRequest({
    required this.id,
    required this.userId,
    String? date,
    double? totalAmount,
    required List<UpdateOrderItemRequest> orderItems,
  }) : date = date ?? DateTime.now().toIso8601String().split('T').first,
       totalAmount = totalAmount ?? 0.0,
       products = orderItems;

  List<UpdateOrderItemRequest> get orderItems => products;

  UpdateOrderRequest copyWith({
    int? id,
    int? userId,
    String? date,
    double? totalAmount,
    List<UpdateOrderItemRequest>? orderItems,
  }) {
    return UpdateOrderRequest(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      date: date ?? this.date,
      totalAmount: totalAmount ?? this.totalAmount,
      orderItems: orderItems ?? products,
    );
  }

  // المتوافق 100% مع FakeStoreAPI PUT /carts/:id
  Map<String, dynamic> toJson() => {
    'userId': userId,
    'date': date,
    'products': products.map((e) => e.toJson()).toList(),
  };
}

class UpdateOrderItemRequest {
  final int id;
  final int orderId;
  final int productId;
  final int quantity;
  final double unitPrice;

  UpdateOrderItemRequest({
    int? id,
    int? orderId,
    required this.productId,
    required this.quantity,
    this.unitPrice = 0.0,
  }) : id = id ?? productId,
       orderId = orderId ?? 0;

  UpdateOrderItemRequest copyWith({
    int? id,
    int? orderId,
    int? productId,
    int? quantity,
    double? unitPrice,
  }) {
    return UpdateOrderItemRequest(
      id: id ?? this.id,
      orderId: orderId ?? this.orderId,
      productId: productId ?? this.productId,
      quantity: quantity ?? this.quantity,
      unitPrice: unitPrice ?? this.unitPrice,
    );
  }

  Map<String, dynamic> toJson() => {
    'productId': productId,
    'quantity': quantity,
  };
}
