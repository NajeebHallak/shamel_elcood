class OrderItemModel {
  final int id;
  final int productId;
  final String productName;
  final String? productImage;
  final double unitPrice;
  final int quantity;
  final double totalPrice;

  OrderItemModel({
    int? id,
    required this.productId,
    String? productName,
    this.productImage,
    double? unitPrice,
    required this.quantity,
    double? totalPrice,
  }) : id = id ?? productId,
       productName = productName ?? 'منتج رقم #$productId',
       unitPrice = unitPrice ?? 0.0,
       totalPrice = totalPrice ?? ((unitPrice ?? 0.0) * quantity);

  factory OrderItemModel.fromJson(Map<String, dynamic> json) {
    final productMap = json['product'] as Map<String, dynamic>?;

    final int pId =
        (json['productId'] as num?)?.toInt() ??
        (json['product_ID'] as num?)?.toInt() ??
        (json['id'] as num?)?.toInt() ??
        0;

    final int qty = (json['quantity'] as num?)?.toInt() ?? 1;

    final double price =
        (json['unitPrice'] as num?)?.toDouble() ??
        (productMap != null ? (productMap['price'] as num?)?.toDouble() : null) ??
        0.0;

    final double total =
        (json['totalPrice'] as num?)?.toDouble() ?? (price * qty);

    final String name =
        (json['productName'] as String?) ??
        (productMap != null ? (productMap['name'] as String?) ?? (productMap['title'] as String?) : null) ??
        'منتج رقم #$pId';

    final String? image =
        (json['productImage'] as String?) ??
        (productMap != null ? (productMap['imageUrl'] as String?) ?? (productMap['image'] as String?) : null);

    return OrderItemModel(
      id: (json['id'] as num?)?.toInt() ?? pId,
      productId: pId,
      productName: name,
      productImage: image,
      unitPrice: price,
      quantity: qty,
      totalPrice: total,
    );
  }

  Map<String, dynamic> toJson() => {
    'productId': productId,
    'quantity': quantity,
  };
}
