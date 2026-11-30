import 'package:al_attrash/features/product/data/model/product_model.dart';

class CategoryModel {
  final String name;
  final List<ProductModel>? products;

  const CategoryModel({required this.name, this.products});

  /// توافقية: المعرف هو اسم القسم
  dynamic get categoryId => name;
  String? get description => null;

  factory CategoryModel.fromJson(dynamic json) {
    if (json is String) {
      return CategoryModel(name: json);
    } else if (json is Map<String, dynamic>) {
      return CategoryModel(
        name: (json['name'] ?? json['category'] ?? '').toString(),
        products: json['products'] != null && json['products'] is List
            ? (json['products'] as List)
                  .map((p) => ProductModel.fromJson(p as Map<String, dynamic>))
                  .toList()
            : null,
      );
    }
    return CategoryModel(name: json?.toString() ?? '');
  }

  Map<String, dynamic> toJson() => {
    'name': name,
    if (products != null) 'products': products!.map((p) => p.toJson()).toList(),
  };

  /// الاسم المعروض للمستخدم باللغة العربية لتصنيفات FakeStoreAPI
  String get displayName {
    switch (name.toLowerCase()) {
      case 'electronics':
        return 'إلكترونيات';
      case 'jewelery':
        return 'مجوهرات';
      case "men's clothing":
        return 'أزياء رجالية';
      case "women's clothing":
        return 'أزياء نسائية';
      default:
        return name;
    }
  }

  CategoryModel copyWith({String? name, List<ProductModel>? products}) {
    return CategoryModel(
      name: name ?? this.name,
      products: products ?? this.products,
    );
  }

  @override
  String toString() => name;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CategoryModel &&
          runtimeType == other.runtimeType &&
          name == other.name;

  @override
  int get hashCode => name.hashCode;
}
