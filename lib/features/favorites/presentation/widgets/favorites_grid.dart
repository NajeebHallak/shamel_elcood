import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/wigets/category_product_card.dart';
import 'package:al_attrash/features/favorites/data/model/favorite_product_model.dart';
import 'package:flutter/material.dart';

class FavoritesGrid extends StatelessWidget {
  final List<FavoriteProductModel> favoriteProducts;

  const FavoritesGrid({super.key, required this.favoriteProducts});

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: Consts.kPadding,
      sliver: SliverGrid(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 16.rH,
          crossAxisSpacing: 16.rW,
          childAspectRatio: 0.62,
        ),
        delegate: SliverChildBuilderDelegate((context, index) {
          final product = favoriteProducts[index];

          return CategoryProductCard(productModel: product);
        }, childCount: favoriteProducts.length),
      ),
    );
  }
}
