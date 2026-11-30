import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/core/services/api_server_elcood.dart';
import 'package:al_attrash/features/category/data/model/category_model.dart';
import 'package:al_attrash/features/category/domain/repository/category_repo.dart';
import 'package:al_attrash/features/product/data/model/product_model.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class CategoryRepoImpl implements CategoryRepo {
  final ApiServerElcood apiServer;

  CategoryRepoImpl(this.apiServer);

  @override
  Future<Either<Failure, List<CategoryModel>>> fetchCategories() async {
    try {
      final response = await apiServer.get(endpoint: 'products/categories');

      final List<CategoryModel> categories = (response as List)
          .map((item) => CategoryModel.fromJson(item))
          .toList();

      return right(categories);
    } on DioException catch (e) {
      return left(ServerFailure.fromDioError(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ProductModel>>> fetchCategoryProducts({
    required String categoryName,
  }) async {
    try {
      final response = await apiServer.get(
        endpoint: 'products/category/$categoryName',
      );

      final List<ProductModel> products = (response as List)
          .map((item) => ProductModel.fromJson(item as Map<String, dynamic>))
          .toList();

      return right(products);
    } on DioException catch (e) {
      return left(ServerFailure.fromDioError(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, CategoryModel>> fetchCategoryDetails({
    required String categoryName,
  }) async {
    try {
      final productsResult = await fetchCategoryProducts(
        categoryName: categoryName,
      );

      return productsResult.fold(
        (failure) => left(failure),
        (products) =>
            right(CategoryModel(name: categoryName, products: products)),
      );
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, CategoryModel>> addCategory({
    required String name,
    String? description,
  }) async {
    // FakeStoreAPI لا يوفر مساراً مخصصاً لإنشاء جدول تصنيفات جديد، نحاكي النجاح السلس
    return right(CategoryModel(name: name));
  }

  @override
  Future<Either<Failure, Unit>> updateCategory({
    required dynamic categoryId,
    required String name,
    String? description,
  }) async {
    return right(unit);
  }

  @override
  Future<Either<Failure, Unit>> deleteCategory({
    required dynamic categoryId,
  }) async {
    return right(unit);
  }
}
