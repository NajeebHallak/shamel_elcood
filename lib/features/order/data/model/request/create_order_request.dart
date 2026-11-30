class CreateOrderRequest {
  final int? userId;
  final String date;
  final List<CreateOrderItemRequest> products;
  final double totalAmount;

  CreateOrderRequest({
    this.userId,
    String? date,
    required List<CreateOrderItemRequest> orderItems,
    double? totalAmount,
  }) : date = date ?? DateTime.now().toIso8601String().split('T').first,
       products = orderItems,
       totalAmount = totalAmount ?? 0.0;

  List<CreateOrderItemRequest> get orderItems => products;

  CreateOrderRequest copyWith({
    int? userId,
    String? date,
    double? totalAmount,
    List<CreateOrderItemRequest>? orderItems,
  }) {
    return CreateOrderRequest(
      userId: userId ?? this.userId,
      date: date ?? this.date,
      totalAmount: totalAmount ?? this.totalAmount,
      orderItems: orderItems ?? products,
    );
  }

  // الـ JSON المتوافق 100% مع FakeStoreAPI POST /carts
  Map<String, dynamic> toJson() => {
    'userId': userId ?? 1,
    'date': date,
    'products': products.map((e) => e.toJson()).toList(),
  };
}

class CreateOrderItemRequest {
  final int productId;
  final int quantity;
  final double unitPrice;

  CreateOrderItemRequest({
    required this.productId,
    required this.quantity,
    this.unitPrice = 0.0,
  });

  CreateOrderItemRequest copyWith({
    int? productId,
    int? quantity,
    double? unitPrice,
  }) {
    return CreateOrderItemRequest(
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
