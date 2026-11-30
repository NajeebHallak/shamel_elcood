import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/router/app_page_name.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/wigets/bloc_builder_product_card.dart';
import 'package:al_attrash/features/product/data/model/product_model.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CategoryProductCard extends StatelessWidget {
  final ProductModel productModel;

  const CategoryProductCard({super.key, required this.productModel});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: () {
        GoRouter.of(
          context,
        ).push(AppPageName.productDetailsPage, extra: productModel.productId);
      },
      child: Container(
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.circular(20.rW),
          border: Border.all(
            color: colorScheme.primary.withValues(alpha: 0.15),
            width: 1.5.rW,
          ),
          boxShadow: [
            BoxShadow(
              color: colorScheme.primary.withValues(alpha: 0.06),
              blurRadius: 20,
              spreadRadius: 0,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        padding: EdgeInsets.all(12.rW),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🖼️ صورة المنتج مع BoxFit.contain
            Expanded(
              child: Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14.rW),
                  child: Image.network(
                    productModel.imageUrl,
                    fit: BoxFit.contain,
                    width: double.infinity,
                    errorBuilder: (context, error, stackTrace) => Icon(
                      Icons.image_not_supported_rounded,
                      size: 40.rW,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
            ),
            AppGap.h12,

            // 🏷️ اسم المنتج
            Text(
              productModel.name,
              style: AppTextStyle.textStyleTitle(context).copyWith(
                fontWeight: FontWeight.w800,
                color: colorScheme.onSurface,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            AppGap.h4,

            // 📁 اسم القسم باللغة العربية مع التقييم
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    productModel.category.displayName,
                    style: AppTextStyle.textStylelabel(context).copyWith(
                      color: colorScheme.onSurfaceVariant,
                      fontSize: 11.rSp,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (productModel.rating != null)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.star_rounded,
                        size: 14.rSp,
                        color: Colors.amber,
                      ),
                      AppGap.w2,
                      Text(
                        "${productModel.rating!.rate}",
                        style: AppTextStyle.textStylelabel(context).copyWith(
                          fontSize: 11.rSp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
              ],
            ),
            AppGap.h10,

            // 💰 السعر وزر المفضلة
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "\$${productModel.price}",
                  style: AppTextStyle.textStyleTitleBold(context).copyWith(
                    color: colorScheme.primary,
                    fontSize: 16.rSp,
                    fontWeight: FontWeight.w900,
                  ),
                ),

                // 🌟 زر المفضلة التفاعلي مع الـ Cubit
                BlocBuilderProductCard(
                  productModel: productModel,
                  colorScheme: colorScheme,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
