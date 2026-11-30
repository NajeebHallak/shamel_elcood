import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/features/favorites/data/model/favorite_product_model.dart';
import 'package:al_attrash/features/favorites/presentation/widgets/favorites_grid.dart';
import 'package:flutter/material.dart';

class FavoritesBody extends StatelessWidget {
  const FavoritesBody({super.key, required this.favoriteProducts});

  final List<FavoriteProductModel> favoriteProducts;

  @override
  Widget build(BuildContext context) {
    return SliverMainAxisGroup(
      slivers: [
        // 🌟 شبكة المنتجات (تأكد أن FavoritesGrid تُرجع SliverGrid أو SliverToBoxAdapter)
        FavoritesGrid(favoriteProducts: favoriteProducts),

        // 🌟 المسافة السفلية كـ Sliver عادي
        SliverToBoxAdapter(child: SizedBox(height: 100.rH)),
      ],
    );
  }
}
