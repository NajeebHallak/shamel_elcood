import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/utils/toast_helper.dart';
import 'package:al_attrash/features/category/presentation/cubit/featured_category/featured_category_cubit.dart';
import 'package:al_attrash/features/category/presentation/widgets/categories_section_header.dart';
import 'package:al_attrash/features/category/presentation/widgets/category_shimmer.dart';
import 'package:al_attrash/features/category/presentation/widgets/store_categories_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CategoryBlocConsumer extends StatelessWidget {
  final bool isHomeMode;
  final bool showHeader;

  const CategoryBlocConsumer({
    super.key,
    this.isHomeMode = false,
    this.showHeader = false,
  });

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<FeaturedCategoryCubit, FeaturedCategoryState>(
      listener: (context, state) {
        if (state is CategoryCubitFailure) {
          ToastHelper.showError(
            context,
            message: state.errorMessage,
            l10n: AppLocalizations.of(context)!,
          );
        }
      },
      builder: (context, state) {
        if (state is CategoryCubitSuccess) {
          final content = StoreCategoriesSection(
            categoryModel: state.categoryModel,
            isHomeMode: isHomeMode,
          );

          if (showHeader) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [const CategoriesSectionHeader(), AppGap.h8, content],
            );
          }

          return content;
        }

        if (state is CategoryCubitLoading) {
          if (showHeader) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CategoriesSectionHeader(),
                AppGap.h8,
                const CategoryShimmer(),
              ],
            );
          }
          return const CategoryShimmer();
        }

        return const SizedBox.shrink();
      },
    );
  }
}
