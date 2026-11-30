class ProductRequestModel {
  final int? productId;
  final String title;
  final String imageUrl;
  final double price;
  final String description;
  final String category;
  final int stockQuantity;
  final int seasonType;

  ProductRequestModel({
    this.productId,
    required this.title,
    required this.imageUrl,
    required this.price,
    required this.description,
    required this.category,
    this.stockQuantity = 0,
    this.seasonType = 0,
  });

  String get name => title;
  dynamic get categoryId => category;

  Map<String, dynamic> toJson() {
    return {
      if (productId != null) 'id': productId,
      'title': title,
      'price': price,
      'description': description,
      'image': imageUrl,
      'category': category,
    };
  }

  ProductRequestModel copyWith({
    int? productId,
    String? title,
    String? imageUrl,
    double? price,
    String? description,
    String? category,
    int? stockQuantity,
    int? seasonType,
  }) {
    return ProductRequestModel(
      productId: productId ?? this.productId,
      title: title ?? this.title,
      imageUrl: imageUrl ?? this.imageUrl,
      price: price ?? this.price,
      description: description ?? this.description,
      category: category ?? this.category,
      stockQuantity: stockQuantity ?? this.stockQuantity,
      seasonType: seasonType ?? this.seasonType,
    );
  }
}
