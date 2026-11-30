import 'package:al_attrash/core/wigets/custom_shimmer.dart';
import 'package:flutter/material.dart';

/// ويدجت شيمر الأقسام تعتمد الآن على شيمر الكور الموحد
class CategoryShimmer extends StatelessWidget {
  final int itemCount;
  final EdgeInsetsGeometry? padding;

  const CategoryShimmer({
    super.key,
    this.itemCount = 5,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return CustomCategoryShimmer(
      itemCount: itemCount,
      padding: padding,
    );
  }
}

// Alias for compatibility
typedef CatedgoryShimmer = CategoryShimmer;
