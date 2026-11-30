import 'dart:io';
import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/features/product/data/model/product_model.dart';
import 'package:al_attrash/features/product/data/model/product_request_model.dart';
import 'package:dartz/dartz.dart';

abstract class ProductRepo {
  /// جلب كافة المنتجات
  Future<Either<Failure, List<ProductModel>>> fetchAllProducts();

  /// جلب المنتجات حسب القسم (باسم القسم أو معرّفه)
  Future<Either<Failure, List<ProductModel>>> fetchProductsByCategory({
    required String categoryName,
  });

  /// توافقية
  Future<Either<Failure, List<ProductModel>>> fetchProductsByCategoryId({
    required dynamic categoryId,
  });

  /// جلب تفاصيل منتج معين
  Future<Either<Failure, ProductModel>> fetchProductDetails({
    required int productId,
  });

  /// إضافة منتج جديد
  Future<Either<Failure, ProductModel>> addProduct({
    required ProductRequestModel productRequest,
  });

  /// تعديل بيانات منتج
  Future<Either<Failure, Unit>> updateProduct({
    required int productId,
    required ProductRequestModel productRequest,
  });

  /// حذف منتج
  Future<Either<Failure, Unit>> deleteProduct(int productId);

  /// رفع صورة
  Future<Either<Failure, String>> uploadImage(File imageFile);
}
