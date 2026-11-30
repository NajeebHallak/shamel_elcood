import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class ProductImageSlider extends StatelessWidget {
  final String imageUrl;
  final String heroTag;

  const ProductImageSlider({
    super.key,
    required this.imageUrl,
    required this.heroTag,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      height: 360.rH,
      width: double.infinity,
      decoration: BoxDecoration(
        color: isDark
            ? colorScheme.surfaceContainerHighest.withValues(alpha: 0.25)
            : Colors.white,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(32.rW)),
        border: Border(
          bottom: BorderSide(
            color: colorScheme.outline.withValues(alpha: 0.12),
            width: 1.2,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.04),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      padding: EdgeInsets.fromLTRB(28.rW, 60.rH, 28.rW, 28.rH),
      child: Center(
        child: Hero(
          tag: heroTag,
          child: CachedNetworkImage(
            imageUrl: imageUrl,
            fit: BoxFit.contain,
            width: double.infinity,
            height: double.infinity,
            placeholder: (context, url) => Center(
              child: LoadingAnimationWidget.hexagonDots(
                color: colorScheme.primary,
                size: 36.rW,
              ),
            ),
            errorWidget: (context, url, error) => Icon(
              Icons.image_not_supported_rounded,
              color: colorScheme.error,
              size: 48.rW,
            ),
          ),
        ),
      ),
    );
  }
}
