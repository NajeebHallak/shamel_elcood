import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/features/category/data/model/category_model.dart';
import 'package:al_attrash/features/product/data/model/product_model.dart';
import 'package:dartz/dartz.dart';

abstract class CategoryRepo {
  /// جلب كافة الأقسام من الـ API
  Future<Either<Failure, List<CategoryModel>>> fetchCategories();

  /// جلب منتجات قسم معين
  Future<Either<Failure, List<ProductModel>>> fetchCategoryProducts({
    required String categoryName,
  });

  /// جلب تفاصيل القسم والمنتجات التابعة له
  Future<Either<Failure, CategoryModel>> fetchCategoryDetails({
    required String categoryName,
  });

  /// إضافة قسم
  Future<Either<Failure, CategoryModel>> addCategory({
    required String name,
    String? description,
  });

  /// تعديل قسم
  Future<Either<Failure, Unit>> updateCategory({
    required dynamic categoryId,
    required String name,
    String? description,
  });

  /// حذف قسم
  Future<Either<Failure, Unit>> deleteCategory({required dynamic categoryId});
}
