import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/utils/toast_helper.dart';
import 'package:al_attrash/core/wigets/custom_shimmer.dart';
import 'package:al_attrash/core/wigets/custom_error_widget.dart';
import 'package:al_attrash/features/category/presentation/cubit/category_details/category_details_cubit.dart';
import 'package:al_attrash/features/category/presentation/cubit/featured_category/featured_category_cubit.dart';
import 'package:al_attrash/features/category/presentation/widgets/category_details_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class CategoryDetailsPage extends StatelessWidget {
  const CategoryDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<CategoryDetailsCubit, CategoryDetailsState>(
        listener: (context, state) {
          if (state is DeleteDetailsCategorySuccess) {
            ToastHelper.showSuccess(
              context,
              message: 'تم حذف القسم بنجاح ',
              l10n: AppLocalizations.of(context)!,
            );
            GoRouter.of(context).pop();
            BlocProvider.of<FeaturedCategoryCubit>(context).getCategory();
          }
        },
        builder: (context, state) {
          if (state is CategoryDetailsLoading) {
            return const CustomProductGridShimmer();
          } else if (state is CategoryDetailsFailure) {
            return CustomErrorWidget(
              errorMessage: state.errorMessage,
              onPressed: () {},
            );
          } else if (state is CategoryDetailsSuccess) {
            final category = state.categoryModel;
            final products = category.products ?? [];

            return CategoryDetailsBody(category: category, products: products);
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
