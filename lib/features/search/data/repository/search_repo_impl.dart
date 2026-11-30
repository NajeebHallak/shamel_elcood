import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/core/services/api_server_elcood.dart';
import 'package:al_attrash/features/product/data/model/product_model.dart';
import 'package:al_attrash/features/search/domain/repository/search_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class SearchRepoImpl implements SearchRepo {
  final ApiServerElcood apiServer;
  List<ProductModel>? _cachedProducts;

  SearchRepoImpl(this.apiServer);

  @override
  Future<Either<Failure, List<ProductModel>>> searchProducts({
    bool forceRefresh = false,
  }) async {
    // ⚡ إذا كانت البيانات محملة مسبقاً في الذاكرة، نرجعها فوراً بسرعة 0ms
    if (!forceRefresh && _cachedProducts != null && _cachedProducts!.isNotEmpty) {
      return right(_cachedProducts!);
    }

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

      _cachedProducts = products;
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

  /// تحديث الكاش يدوياً عند الحاجة
  void updateCache(List<ProductModel> products) {
    _cachedProducts = products;
  }
}
