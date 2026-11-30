import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/features/main/presentation/cubit/main_layout_cubit.dart';
import 'package:al_attrash/features/product/presentation/cubit/featured_product/featured_product_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CategoriesSectionHeader extends StatelessWidget {
  const CategoriesSectionHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.rW, vertical: 8.rH),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 4.rW,
                height: 22.rH,
                decoration: BoxDecoration(
                  color: colorScheme.primary,
                  borderRadius: BorderRadius.circular(4.rW),
                ),
              ),
              SizedBox(width: 10.rW),
              Text(
                l10n.categories,
                style: AppTextStyle.textStyleTitleBold(
                  context,
                ).copyWith(fontSize: 18.rW),
              ),
            ],
          ),
          InkWell(
            onTap: () {
              // 1️⃣ تعيين القسم النشط على "الكل" وتحميل جميع المنتجات
              BlocProvider.of<FeaturedProductCubit>(context).getAllProducts();
              // 2️⃣ الانتقال فوراً لتاب المتجر
              BlocProvider.of<MainLayoutCubit>(context).emitChangePage(1);
            },
            borderRadius: BorderRadius.circular(12.rW),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10.rW, vertical: 4.rH),
              decoration: BoxDecoration(
                color: colorScheme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12.rW),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    l10n.allCategories,
                    style: TextStyle(
                      color: colorScheme.primary,
                      fontWeight: FontWeight.bold,
                      fontSize: 12.rW,
                    ),
                  ),
                  SizedBox(width: 4.rW),
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 11.rW,
                    color: colorScheme.primary,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
