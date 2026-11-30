import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/wigets/bloc_builder_product_card.dart';
import 'package:al_attrash/features/product/data/model/product_model.dart';
import 'package:flutter/material.dart';

class ProductInfoSection extends StatelessWidget {
  final ProductModel product;

  const ProductInfoSection({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: Consts.kPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1️⃣ القسم والتصنيف + التقييم من الـ API
          Row(
            children: [
              if (product.category.displayName.isNotEmpty)
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.rW,
                    vertical: 5.rH,
                  ),
                  decoration: BoxDecoration(
                    color: colorScheme.primary.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(10.rW),
                    border: Border.all(
                      color: colorScheme.primary.withValues(alpha: 0.25),
                    ),
                  ),
                  child: Text(
                    product.category.displayName,
                    style: AppTextStyle.textStylelabel(context).copyWith(
                      color: colorScheme.primary,
                      fontWeight: FontWeight.w700,
                      fontSize: 12.rSp,
                    ),
                  ),
                ),
              if (product.rating != null) ...[
                AppGap.w10,
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.rW,
                    vertical: 5.rH,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.amber.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(10.rW),
                    border: Border.all(
                      color: Colors.amber.withValues(alpha: 0.35),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.star_rounded,
                        size: 16.rW,
                        color: Colors.amber.shade700,
                      ),
                      AppGap.w4,
                      Text(
                        '${product.rating!.rate}',
                        style: AppTextStyle.textStylelabel(context).copyWith(
                          fontWeight: FontWeight.w800,
                          fontSize: 12.rSp,
                          color: colorScheme.onSurface,
                        ),
                      ),
                      AppGap.w4,
                      Text(
                        '(${product.rating!.count})',
                        style: AppTextStyle.textStylelabel(context).copyWith(
                          fontSize: 11.rSp,
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
          AppGap.h16,

          // 2️⃣ اسم المنتج + زر المفضلة
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  product.name,
                  style: AppTextStyle.textStyleTitleBold(
                    context,
                  ).copyWith(fontSize: 20.rSp, height: 1.3),
                ),
              ),
              AppGap.w12,
              BlocBuilderProductCard(
                productModel: product,
                colorScheme: colorScheme,
              ),
            ],
          ),
          AppGap.h12,

          // 3️⃣ السعر
          Text(
            '\$${product.price.toStringAsFixed(2)}',
            style: AppTextStyle.textStyleTitleBold(context).copyWith(
              color: colorScheme.primary,
              fontSize: 24.rSp,
              fontWeight: FontWeight.w900,
            ),
          ),
          AppGap.h24,

          // 4️⃣ العنوان والوصف الحقيقي للمنتج من الـ API
          Text(
            'وصف المنتج',
            style: AppTextStyle.textStyleTitleBold(
              context,
            ).copyWith(fontSize: 16.rSp),
          ),
          AppGap.h8,
          Text(
            product.description,
            style: AppTextStyle.textStylelabel(context).copyWith(
              color: colorScheme.onSurfaceVariant,
              height: 1.6,
              fontSize: 13.5.rSp,
            ),
          ),
          AppGap.h24,
        ],
      ),
    );
  }
}
