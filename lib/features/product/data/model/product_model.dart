import 'package:al_attrash/features/category/data/model/category_model.dart';

class ProductModel {
  final int id;
  final String title;
  final double price;
  final String description;
  final CategoryModel category;
  final String image;
  final RatingModel? rating;

  ProductModel({
    int? id,
    int? productId,
    String? title,
    String? name,
    required this.price,
    required this.description,
    dynamic category,
    String? image,
    String? imageUrl,
    int? stockQuantity,
    int? categoryId,
    this.rating,
  }) : id = id ?? productId ?? 0,
       title = title ?? name ?? '',
       image = image ?? imageUrl ?? '',
       category = category is CategoryModel
           ? category
           : CategoryModel.fromJson(category);

  // Getters للتوافقية الكاملة عبر المشروع
  int get productId => id;
  String get name => title;
  String get imageUrl => image;
  int get categoryId => 0;
  int get stockQuantity => rating?.count ?? 0;

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id:
          (json['id'] as num?)?.toInt() ??
          (json['product_ID'] as num?)?.toInt() ??
          0,
      title: json['title'] as String? ?? json['name'] as String? ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      description: json['description'] as String? ?? '',
      category: CategoryModel.fromJson(json['category']),
      image: json['image'] as String? ?? json['imageUrl'] as String? ?? '',
      rating: json['rating'] != null && json['rating'] is Map<String, dynamic>
          ? RatingModel.fromJson(json['rating'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'price': price,
      'description': description,
      'category': category.name,
      'image': image,
      if (rating != null) 'rating': rating!.toJson(),
    };
  }

  ProductModel copyWith({
    int? id,
    String? title,
    double? price,
    String? description,
    CategoryModel? category,
    String? image,
    RatingModel? rating,
  }) {
    return ProductModel(
      id: id ?? this.id,
      title: title ?? this.title,
      price: price ?? this.price,
      description: description ?? this.description,
      category: category ?? this.category,
      image: image ?? this.image,
      rating: rating ?? this.rating,
    );
  }
}

class RatingModel {
  final double rate;
  final int count;

  RatingModel({required this.rate, required this.count});

  factory RatingModel.fromJson(Map<String, dynamic> json) {
    return RatingModel(
      rate: (json['rate'] as num?)?.toDouble() ?? 0.0,
      count: (json['count'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {'rate': rate, 'count': count};
  }
}
