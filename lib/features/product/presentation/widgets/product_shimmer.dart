import 'package:al_attrash/core/wigets/custom_shimmer.dart';
import 'package:flutter/material.dart';

/// ويدجت شيمر المنتجات تعتمد الآن على شيمر الكور الموحد بنفس تأثير تفاصيل الحساب
class ProductShimmer extends StatelessWidget {
  final int itemCount;
  final EdgeInsetsGeometry? padding;

  const ProductShimmer({
    super.key,
    this.itemCount = 6,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return CustomProductGridShimmer(
      itemCount: itemCount,
      padding: padding,
    );
  }
}
