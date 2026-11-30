import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/utils/toast_helper.dart';
import 'package:al_attrash/core/wigets/custom_empty_widget.dart';
import 'package:al_attrash/core/wigets/custom_error_widget.dart';
import 'package:al_attrash/features/category/presentation/cubit/featured_category/featured_category_cubit.dart';
import 'package:al_attrash/features/product/presentation/cubit/featured_product/featured_product_cubit.dart';
import 'package:al_attrash/features/product/presentation/widgets/product_shimmer.dart';
import 'package:al_attrash/features/product/presentation/widgets/store_products_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductBlocConsumer extends StatelessWidget {
  const ProductBlocConsumer({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<FeaturedProductCubit, FeaturedProductState>(
      listener: (context, state) {
        if (state is FeaturedProductFailure) {
          ToastHelper.showError(
            context,
            message: state.errorMessage,
            l10n: AppLocalizations.of(context)!,
          );
        }
        if (state is FetchAllProductsFailure) {
          ToastHelper.showError(
            context,
            message: state.errorMessage,
            l10n: AppLocalizations.of(context)!,
          );
        }
      },
      builder: (context, state) {
        if (state is FeaturedProductSuccess) {
          if (state.product.isEmpty) {
            return CustomEmptyWidget(
              icon: Icons.stars_rounded,
              title: 'لا توجد منتجات مميزة حالياً',
              subTitle:
                  'نعمل على إضافة أفضل العروض والمنتجات المميزة لك، تابعنا قريباً!',
              iconText: 'تصفح جميع الأقسام',
              iconInBotton: const Icon(Icons.grid_view_rounded),
              onPressed: () {},
            );
          }
          final String? sectionTitle = state.product.isNotEmpty
              ? state.product[0].category.displayName
              : null;
          final String? categoryRawName = state.product.isNotEmpty
              ? state.product[0].category.name
              : null;
          return StoreProductsSection(
            productModel: state.product,
            title: sectionTitle,
            categoryRawName: categoryRawName,
          );
        } else if (state is FetchAllProductsSuccess) {
          if (state.products.isEmpty) {
            return CustomEmptyWidget(
              icon: Icons.stars_rounded,
              title: 'لا توجد منتجات في هذا القسم حالياً',
              subTitle:
                  'نعمل على إضافة أفضل العروض والمنتجات المميزة لك، تابعنا قريباً!',
              iconText: 'تصفح باقي الأقسام',
              iconInBotton: const Icon(Icons.grid_view_rounded),
              onPressed: () {},
            );
          }
          final String title =
              AppLocalizations.of(context)?.allProducts ?? 'كل المنتجات';
          return StoreProductsSection(
            productModel: state.products,
            title: title,
          );
        } else if (state is FeaturedProductFailure) {
          return CustomErrorWidget(
            errorMessage: state.errorMessage,
            onPressed: () {
              BlocProvider.of<FeaturedCategoryCubit>(context).getCategory();
            },
          );
        } else if (state is FetchAllProductsFailure) {
          return CustomErrorWidget(
            errorMessage: state.errorMessage,
            onPressed: () {
              BlocProvider.of<FeaturedCategoryCubit>(context).getCategory();
            },
          );
        }
        return const ProductShimmer();
      },
    );
  }
}
