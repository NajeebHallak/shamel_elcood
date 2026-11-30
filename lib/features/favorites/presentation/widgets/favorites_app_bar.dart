import 'package:flutter/material.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';

class FavoritesAppBar extends StatelessWidget {
  const FavoritesAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SliverAppBar(
      backgroundColor: colorScheme.surface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      pinned: true,
      expandedHeight: 140.rH,
      flexibleSpace: FlexibleSpaceBar(
        titlePadding: EdgeInsets.only(left: 20.rW, right: 20.rW, bottom: 16.rH),
        centerTitle: false,
        title: Text(
          'المفضلة',
          style: AppTextStyle.textStyleTitleBold(
            context,
          ).copyWith(fontSize: 28.rSp, color: colorScheme.onSurface),
        ),
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                colorScheme.primary.withValues(alpha: 0.05),
                colorScheme.surface,
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Stack(
            children: [
              // أيقونة خلفية خفيفة تعطي جمالية (Watermark)
              Positioned(
                right: -30.rW,
                top: -10.rH,
                child: Icon(
                  Icons.favorite_rounded,
                  size: 150.rW,
                  color: colorScheme.primary.withValues(alpha: 0.05),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
