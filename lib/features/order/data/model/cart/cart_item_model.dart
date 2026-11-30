class CartItemModel {
  final int productId;
  final String name;
  final double price;
  final String imageUrl;
  final String categoryName;
  int quantity;

  CartItemModel({
    required this.productId,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.categoryName,
    this.quantity = 1,
  });

  /// حساب إجمالي السعر لهذا المنتج بناءً على الكمية
  double get totalPrice => price * quantity;

  /// ميثود لتسهيل عملية نسخ العنصر عند تعديل الكمية (Immutable approach)
  CartItemModel copyWith({
    int? productId,
    String? name,
    double? price,
    String? imageUrl,
    String? categoryName,
    int? quantity,
  }) {
    return CartItemModel(
      productId: productId ?? this.productId,
      name: name ?? this.name,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      categoryName: categoryName ?? this.categoryName,
      quantity: quantity ?? this.quantity,
    );
  }
}
