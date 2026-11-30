import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/features/favorites/presentation/cubit/favorites/favorites_cubit.dart';
import 'package:al_attrash/features/favorites/presentation/cubit/favorites/favorites_state.dart';
import 'package:al_attrash/features/product/data/model/product_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BlocBuilderProductCard extends StatelessWidget {
  const BlocBuilderProductCard({
    super.key,
    required this.productModel,
    required this.colorScheme,
  });

  final ProductModel productModel;
  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoritesCubit, FavoritesState>(
      builder: (context, state) {
        final cubit = BlocProvider.of<FavoritesCubit>(context);
        final bool isFavorite = cubit.isFavorite(productModel.productId);

        return Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              cubit.toggleFavorite(productId: productModel.productId);
            },
            borderRadius: BorderRadius.circular(50.rW),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              padding: EdgeInsets.all(8.rW),
              decoration: BoxDecoration(
                color: isFavorite
                    ? Colors.red.withValues(alpha: 0.1)
                    : colorScheme.surfaceContainerHighest.withValues(
                        alpha: 0.3,
                      ),
                shape: BoxShape.circle,
                border: Border.all(
                  color: isFavorite
                      ? Colors.red.withValues(alpha: 0.3)
                      : Colors.transparent,
                  width: 1.rW,
                ),
              ),
              child: Icon(
                isFavorite
                    ? Icons.favorite_rounded
                    : Icons.favorite_border_rounded,
                color: isFavorite ? Colors.red : colorScheme.onSurfaceVariant,
                size: 20.rSp,
              ),
            ),
          ),
        );
      },
    );
  }
}
