import 'dart:convert';
import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/core/services/api_server_elcood.dart';
import 'package:al_attrash/core/services/cache_helper.dart';
import 'package:al_attrash/features/favorites/data/model/favorite_product_model.dart';
import 'package:al_attrash/features/favorites/data/model/favorite_response_model.dart';
import 'package:al_attrash/features/favorites/domain/repository/favorites_repo.dart';
import 'package:al_attrash/features/product/data/model/product_model.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class FavoritesRepoImpl implements FavoritesRepo {
  final ApiServerElcood apiServer;
  static const String _favKey = 'kFavoriteProductIds';

  FavoritesRepoImpl(this.apiServer);

  List<int> _getCachedIds() {
    final raw = CacheHelper.getData(key: _favKey);
    if (raw == null) return [];
    if (raw is String && raw.isNotEmpty) {
      try {
        final decoded = jsonDecode(raw);
        if (decoded is List) {
          return decoded.map((e) => (e as num).toInt()).toList();
        }
      } catch (_) {}
    }
    return [];
  }

  Future<void> _saveCachedIds(List<int> ids) async {
    await CacheHelper.saveData(key: _favKey, value: jsonEncode(ids));
  }

  @override
  Future<Either<Failure, List<FavoriteProductModel>>> getFavorites() async {
    try {
      final favIds = _getCachedIds();
      if (favIds.isEmpty) {
        return right([]);
      }

      // جلب المنتجات من FakeStoreAPI ومطابقتها مع المعرفات المفضلة
      final response = await apiServer.get(endpoint: 'products');
      if (response is List) {
        final allProducts = response
            .map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
            .toList();

        final favProducts = allProducts
            .where((p) => favIds.contains(p.id) || favIds.contains(p.productId))
            .toList();

        return right(favProducts);
      }

      return right([]);
    } on DioException catch (e) {
      return left(ServerFailure.fromDioError(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, FavoriteResponseModel>> addToFavorites({
    required int productId,
  }) async {
    try {
      final ids = _getCachedIds();
      if (!ids.contains(productId)) {
        ids.add(productId);
        await _saveCachedIds(ids);
      }
      return right(
        FavoriteResponseModel(message: 'تم إضافة المنتج إلى المفضلة بنجاح'),
      );
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> removeFromFavorites({
    required int productId,
  }) async {
    try {
      final ids = _getCachedIds();
      ids.remove(productId);
      await _saveCachedIds(ids);
      return right(null);
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }
}
