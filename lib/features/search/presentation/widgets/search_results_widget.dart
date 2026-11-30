import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/wigets/category_product_card.dart';
import 'package:al_attrash/features/product/data/model/product_model.dart';
import 'package:flutter/material.dart';

class SearchResultsWidget extends StatelessWidget {
  final List<ProductModel> productModel;
  const SearchResultsWidget({super.key, required this.productModel});

  @override
  Widget build(BuildContext context) {
    if (productModel.isEmpty) {
      final colorScheme = Theme.of(context).colorScheme;
      final l10n = AppLocalizations.of(context);

      return Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 32.rW),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(20.rW),
                decoration: BoxDecoration(
                  color: colorScheme.error.withValues(alpha: 0.08),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.search_off_rounded,
                  size: 56.rW,
                  color: colorScheme.error,
                ),
              ),
              AppGap.h16,
              Text(
                l10n?.noSearchResults ?? 'لم يتم العثور على أي نتائج',
                style: AppTextStyle.textStyleTitleBold(context).copyWith(
                  fontSize: 16.rSp,
                ),
                textAlign: TextAlign.center,
              ),
              AppGap.h8,
              Text(
                l10n?.noSearchResultsSubtitle ?? 'جرّب البحث بكلمات أخرى',
                style: AppTextStyle.textStylelabel(context).copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    return GridView.builder(
      padding: Consts.kPadding,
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
    );
  }
}
