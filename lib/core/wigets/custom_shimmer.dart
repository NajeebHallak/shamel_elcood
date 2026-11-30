import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

/// 🌟 ويدجت شيمر رئيسية وموحدة لكامل التطبيق
/// تعتمد نفس تأثير الشيمر الانسيابي المعتمد في تفاصيل الحساب
/// وتتكيف تلقائياً مع الثيم الفاتح والداكن
class CustomShimmer extends StatelessWidget {
  final Widget child;
  final Color? baseColor;
  final Color? highlightColor;

  const CustomShimmer({
    super.key,
    required this.child,
    this.baseColor,
    this.highlightColor,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final defaultBase = isDark ? Colors.grey[850]! : Colors.grey[300]!;
    final defaultHighlight = isDark ? Colors.grey[700]! : Colors.grey[100]!;

    return Shimmer.fromColors(
      baseColor: baseColor ?? defaultBase,
      highlightColor: highlightColor ?? defaultHighlight,
      child: child,
    );
  }
}

/// 📦 حاوية شيمر قابلة لإعادة الاستخدام بأشكال وأبعاد متجاوبة
class CustomShimmerContainer extends StatelessWidget {
  final double? width;
  final double? height;
  final double borderRadius;
  final EdgeInsetsGeometry? margin;
  final BoxShape shape;
  final Color color;

  const CustomShimmerContainer({
    super.key,
    this.width,
    this.height,
    this.borderRadius = 12.0,
    this.margin,
    this.shape = BoxShape.rectangle,
    this.color = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      margin: margin,
      decoration: BoxDecoration(
        color: color,
        shape: shape,
        borderRadius:
            shape == BoxShape.rectangle
                ? BorderRadius.circular(borderRadius)
                : null,
      ),
    );
  }
}

/// 📁 ويدجت شيمر موحدة للأقسام (قائمة أفقية بموجة شيمر موحدة واحدة)
class CustomCategoryShimmer extends StatelessWidget {
  final int itemCount;
  final EdgeInsetsGeometry? padding;

  const CustomCategoryShimmer({
    super.key,
    this.itemCount = 5,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SizedBox(
      height: 88.rH,
      child: CustomShimmer(
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: itemCount,
          padding: padding ??
              EdgeInsets.symmetric(horizontal: 16.rW, vertical: 4.rH),
          itemBuilder: (context, index) => Container(
            width: 135.rW,
            margin: EdgeInsets.symmetric(horizontal: 6.rW),
            padding: EdgeInsets.symmetric(horizontal: 14.rW, vertical: 10.rH),
            decoration: BoxDecoration(
              color: colorScheme.surface,
              borderRadius: BorderRadius.circular(18.rW),
              border: Border.all(
                color: colorScheme.outlineVariant.withValues(alpha: 0.3),
                width: 1.rW,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // أيقونة القسم
                CustomShimmerContainer(
                  width: 32.rW,
                  height: 32.rW,
                  shape: BoxShape.circle,
                ),
                AppGap.h8,
                // اسم القسم
                CustomShimmerContainer(
                  width: 80.rW,
                  height: 12.rH,
                  borderRadius: 6.rW,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// 🛍️ ويدجت شيمر موحدة لشبكة المنتجات (مطابقة 100% لأبعاد وتصميم بطاقة المنتج)
class CustomProductGridShimmer extends StatelessWidget {
  final int itemCount;
  final EdgeInsetsGeometry? padding;
  final bool shrinkWrap;
  final ScrollPhysics? physics;

  const CustomProductGridShimmer({
    super.key,
    this.itemCount = 6,
    this.padding,
    this.shrinkWrap = true,
    this.physics = const NeverScrollableScrollPhysics(),
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return CustomShimmer(
      child: Padding(
        padding: padding ?? Consts.kPadding,
        child: GridView.builder(
          shrinkWrap: shrinkWrap,
          physics: physics,
          itemCount: itemCount,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16.rH,
            crossAxisSpacing: 16.rW,
            childAspectRatio: 0.62,
          ),
          itemBuilder: (context, index) => Container(
            padding: EdgeInsets.all(12.rW),
            decoration: BoxDecoration(
              color: colorScheme.surface,
              borderRadius: BorderRadius.circular(20.rW),
              border: Border.all(
                color: colorScheme.outlineVariant.withValues(alpha: 0.3),
                width: 1.5.rW,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // صورة المنتج
                Expanded(
                  child: CustomShimmerContainer(
                    width: double.infinity,
                    borderRadius: 14.rW,
                  ),
                ),
                AppGap.h12,

                // اسم المنتج
                CustomShimmerContainer(
                  width: 110.rW,
                  height: 14.rH,
                  borderRadius: 4.rW,
                ),
                AppGap.h6,

                // القسم والتقييم
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomShimmerContainer(
                      width: 65.rW,
                      height: 11.rH,
                      borderRadius: 4.rW,
                    ),
                    CustomShimmerContainer(
                      width: 30.rW,
                      height: 11.rH,
                      borderRadius: 4.rW,
                    ),
                  ],
                ),
                AppGap.h10,

                // السعر وزر الإجراء
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CustomShimmerContainer(
                      width: 55.rW,
                      height: 16.rH,
                      borderRadius: 4.rW,
                    ),
                    CustomShimmerContainer(
                      width: 32.rW,
                      height: 32.rW,
                      shape: BoxShape.circle,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// 📋 ويدجت شيمر موحدة لقائمة الطلبات
class CustomOrdersListShimmer extends StatelessWidget {
  final int itemCount;
  final EdgeInsetsGeometry? padding;

  const CustomOrdersListShimmer({
    super.key,
    this.itemCount = 4,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return CustomShimmer(
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: padding ?? Consts.kPadding,
        itemCount: itemCount,
        separatorBuilder: (context, index) => AppGap.h12,
        itemBuilder: (context, index) => Container(
          padding: EdgeInsets.fromLTRB(16.rW, 16.rH, 20.rW, 12.rH),
          decoration: BoxDecoration(
            color: colorScheme.surface,
            borderRadius: BorderRadius.circular(AppRadius.r20.rW),
            border: Border.all(
              color: colorScheme.outlineVariant.withValues(alpha: 0.3),
              width: 1.2,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // الهيدر
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      CustomShimmerContainer(
                        width: 32.rW,
                        height: 32.rW,
                        shape: BoxShape.circle,
                      ),
                      AppGap.w8,
                      CustomShimmerContainer(
                        width: 100.rW,
                        height: 14.rH,
                        borderRadius: 6.rW,
                      ),
                    ],
                  ),
                  CustomShimmerContainer(
                    width: 48.rW,
                    height: 22.rH,
                    borderRadius: 6.rW,
                  ),
                ],
              ),
              AppGap.h12,
              Divider(
                height: 1,
                thickness: 1,
                color: colorScheme.outlineVariant.withValues(alpha: 0.2),
              ),
              AppGap.h12,
              // أسطر المعلومات والسعر
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomShimmerContainer(
                        width: 130.rW,
                        height: 12.rH,
                        borderRadius: 4.rW,
                      ),
                      AppGap.h8,
                      CustomShimmerContainer(
                        width: 100.rW,
                        height: 12.rH,
                        borderRadius: 4.rW,
                      ),
                    ],
                  ),
                  CustomShimmerContainer(
                    width: 70.rW,
                    height: 36.rH,
                    borderRadius: 12.rW,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 📱 ويدجت شيمر موحدة لشاشة تفاصيل المنتج
class CustomProductDetailsShimmer extends StatelessWidget {
  const CustomProductDetailsShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      child: CustomShimmer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // صورة المنتج الكبيرة
            CustomShimmerContainer(
              width: double.infinity,
              height: 300.rH,
              borderRadius: 0,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.rW, vertical: 16.rH),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // اسم المنتج
                  CustomShimmerContainer(
                    width: 220.rW,
                    height: 20.rH,
                    borderRadius: 6.rW,
                  ),
                  AppGap.h12,
                  // القسم والتقييم
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomShimmerContainer(
                        width: 90.rW,
                        height: 14.rH,
                        borderRadius: 6.rW,
                      ),
                      CustomShimmerContainer(
                        width: 60.rW,
                        height: 14.rH,
                        borderRadius: 6.rW,
                      ),
                    ],
                  ),
                  AppGap.h24,
                  // السعر
                  CustomShimmerContainer(
                    width: 80.rW,
                    height: 24.rH,
                    borderRadius: 8.rW,
                  ),
                  AppGap.h24,
                  // عنوان الوصف
                  CustomShimmerContainer(
                    width: 100.rW,
                    height: 16.rH,
                    borderRadius: 4.rW,
                  ),
                  AppGap.h8,
                  // أسطر الوصف
                  CustomShimmerContainer(
                    width: double.infinity,
                    height: 12.rH,
                    borderRadius: 4.rW,
                  ),
                  AppGap.h6,
                  CustomShimmerContainer(
                    width: double.infinity,
                    height: 12.rH,
                    borderRadius: 4.rW,
                  ),
                  AppGap.h6,
                  CustomShimmerContainer(
                    width: 180.rW,
                    height: 12.rH,
                    borderRadius: 4.rW,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
