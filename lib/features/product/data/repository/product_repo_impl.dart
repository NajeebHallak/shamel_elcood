import 'dart:io';

import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/core/services/api_server_elcood.dart';
import 'package:al_attrash/features/product/data/model/product_model.dart';
import 'package:al_attrash/features/product/data/model/product_request_model.dart';
import 'package:al_attrash/features/product/domain/repository/product_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class ProductRepoImpl implements ProductRepo {
  final ApiServerElcood apiServer;

  ProductRepoImpl(this.apiServer);

  @override
  Future<Either<Failure, List<ProductModel>>> fetchAllProducts() async {
    try {
      final response = await apiServer.get(endpoint: 'products');

      if (response == null) return right([]);

      List<dynamic> listData = [];
      if (response is List) {
        listData = response;
      } else if (response is Map && response['data'] is List) {
        listData = response['data'];
      } else {
        return right([]);
      }

      final List<ProductModel> products = listData
          .map((item) => ProductModel.fromJson(item as Map<String, dynamic>))
          .toList();

      return right(products);
    } on DioException catch (e) {
      if (e.response?.statusCode == 404 || e.response?.statusCode == 204) {
        return right([]);
      }
      return left(ServerFailure.fromDioError(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ProductModel>>> fetchProductsByCategory({
    required String categoryName,
  }) async {
    try {
      final response = await apiServer.get(
        endpoint: 'products/category/$categoryName',
      );

      if (response == null) return right([]);

      List<dynamic> listData = [];
      if (response is List) {
        listData = response;
      } else if (response is Map && response['data'] is List) {
        listData = response['data'];
      } else {
        return right([]);
      }

      final List<ProductModel> products = listData
          .map((item) => ProductModel.fromJson(item as Map<String, dynamic>))
          .toList();

      return right(products);
    } on DioException catch (e) {
      if (e.response?.statusCode == 404 || e.response?.statusCode == 204) {
        return right([]);
      }
      return left(ServerFailure.fromDioError(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ProductModel>>> fetchProductsByCategoryId({
    required dynamic categoryId,
  }) {
    return fetchProductsByCategory(categoryName: categoryId.toString());
  }

  @override
  Future<Either<Failure, ProductModel>> fetchProductDetails({
    required int productId,
  }) async {
    try {
      final response = await apiServer.get(endpoint: 'products/$productId');
      return right(ProductModel.fromJson(response as Map<String, dynamic>));
    } on DioException catch (e) {
      return left(ServerFailure.fromDioError(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, ProductModel>> addProduct({
    required ProductRequestModel productRequest,
  }) async {
    try {
      final response = await apiServer.post(
        endpoint: 'products',
        body: productRequest.toJson(),
      );

      return right(ProductModel.fromJson(response as Map<String, dynamic>));
    } on DioException catch (e) {
      return left(ServerFailure.fromDioError(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> updateProduct({
    required int productId,
    required ProductRequestModel productRequest,
  }) async {
    try {
      await apiServer.put(
        endpoint: 'products/$productId',
        body: productRequest.toJson(),
      );

      return right(unit);
    } on DioException catch (e) {
      return left(ServerFailure.fromDioError(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteProduct(int productId) async {
    try {
      await apiServer.delete(endpoint: 'products/$productId');
      return right(unit);
    } on DioException catch (e) {
      return left(ServerFailure.fromDioError(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> uploadImage(File imageFile) async {
    return right(imageFile.path);
  }
}
