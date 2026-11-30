import 'package:al_attrash/features/favorites/data/model/favorite_product_model.dart';

abstract class FavoritesState {}

class FavoritesInitial extends FavoritesState {}

class FavoritesLoading extends FavoritesState {}

class FavoritesSuccess extends FavoritesState {
  final List<FavoriteProductModel> favorites;
  FavoritesSuccess(this.favorites);
}

class FavoritesFailure extends FavoritesState {
  final String errMessage;
  FavoritesFailure(this.errMessage);
}

// حالات سريعة لتفاعل الأزرار (Toggle Favorite)
class FavoriteActionLoading extends FavoritesState {
  final int productId;
  FavoriteActionLoading(this.productId);
}

class FavoriteActionSuccess extends FavoritesState {
  final String message;
  final int productId;
  final bool isAdded;
  FavoriteActionSuccess({
    required this.message,
    required this.productId,
    required this.isAdded,
  });
}

class FavoriteActionFailure extends FavoritesState {
  final String errMessage;
  FavoriteActionFailure(this.errMessage);
}
