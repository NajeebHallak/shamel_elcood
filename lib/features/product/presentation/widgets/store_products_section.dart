import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/router/app_page_name.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/wigets/category_product_card.dart';
import 'package:al_attrash/features/product/data/model/product_model.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class StoreProductsSection extends StatelessWidget {
  final List<ProductModel> productModel;
  final String? title;
  final String? categoryRawName;

  const StoreProductsSection({
    super.key,
    required this.productModel,
    this.title,
    this.categoryRawName,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final String defaultTitle = l10n?.allProducts ?? 'كل المنتجات';

    // استخدام العنوان الممرر أو إذا كانت المنتجات تنتمي لقسم موحد نأخذ اسم القسم، وإلا "كل المنتجات"
    final categoryTitle =
        title ??
        (productModel.isNotEmpty &&
                productModel.every(
                  (p) => p.category.name == productModel[0].category.name,
                )
            ? productModel[0].category.displayName
            : defaultTitle);

    // التحقق هل القسم الحالي هو قسم محدد وليس "كل المنتجات"
    final bool isSpecificCategory =
        categoryTitle != defaultTitle &&
        (categoryRawName != null ||
            (productModel.isNotEmpty &&
                productModel.every(
                  (p) => p.category.name == productModel[0].category.name,
                )));

    final String? effectiveCategoryName =
        categoryRawName ??
        (productModel.isNotEmpty ? productModel[0].category.name : null);

    return Padding(
      padding: Consts.kPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (categoryTitle.isNotEmpty) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // اسم القسم أو "كل المنتجات"
                Text(
                  categoryTitle,
                  style: AppTextStyle.textStyleTitleBold(context),
                ),

                // 📁 زر أنيق وواضح لعرض تفاصيل القسم وإدارته
                if (isSpecificCategory && effectiveCategoryName != null)
                  InkWell(
                    onTap: () {
                      GoRouter.of(context).push(
                        AppPageName.CategoryDetailsPage,
                        extra: effectiveCategoryName,
                      );
                    },
                    borderRadius: BorderRadius.circular(12.rW),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.rW,
                        vertical: 5.rH,
                      ),
                      decoration: BoxDecoration(
                        color: colorScheme.primary.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(12.rW),
                        border: Border.all(
                          color: colorScheme.primary.withValues(alpha: 0.22),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.info_outline_rounded,
                            size: 14.rW,
                            color: colorScheme.primary,
                          ),
                          AppGap.w4,
                          Text(
                            'تفاصيل القسم',
                            style: AppTextStyle.textStylelabel(context)
                                .copyWith(
                                  color: colorScheme.primary,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 11.5.rSp,
                                ),
                          ),
                          AppGap.w2,
                          Icon(
                            Icons.arrow_forward_ios_rounded,
                            size: 10.rW,
                            color: colorScheme.primary,
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
            AppGap.h20,
          ],
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: productModel.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 16.rH,
              crossAxisSpacing: 16.rW,
              childAspectRatio: 0.62,
            ),
            itemBuilder: (context, index) {
              return CategoryProductCard(productModel: productModel[index]);
            },
          ),
        ],
      ),
    );
  }
}
