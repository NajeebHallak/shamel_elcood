import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/features/favorites/data/model/favorite_product_model.dart';
import 'package:al_attrash/features/favorites/data/model/favorite_response_model.dart';
import 'package:dartz/dartz.dart';

abstract class FavoritesRepo {
  /// جلب كافة المنتجات الموجودة في قائمة المفضلة
  Future<Either<Failure, List<FavoriteProductModel>>> getFavorites();

  /// إضافة منتج إلى المفضلة
  Future<Either<Failure, FavoriteResponseModel>> addToFavorites({
    required int productId,
  });

  /// حذف منتج من المفضلة
  Future<Either<Failure, void>> removeFromFavorites({required int productId});
}
