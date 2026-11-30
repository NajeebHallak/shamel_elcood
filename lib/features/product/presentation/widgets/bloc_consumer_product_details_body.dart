import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/utils/toast_helper.dart';
import 'package:al_attrash/core/wigets/custom_shimmer.dart';
import 'package:al_attrash/features/category/presentation/cubit/featured_category/featured_category_cubit.dart';
import 'package:al_attrash/features/product/presentation/cubit/product_details/product_details_cubit.dart';
import 'package:al_attrash/features/product/presentation/widgets/product_details_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class BlocConsumerProductDetailsBody extends StatelessWidget {
  const BlocConsumerProductDetailsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProductDetailsCubit, ProductDetailsState>(
      listener: (context, state) {
        if (state is DeleteProductSuccess) {
          ToastHelper.showSuccess(
            context,
            message: 'تم حذف المنتج بنجاح',
            l10n: AppLocalizations.of(context)!,
          );
          BlocProvider.of<FeaturedCategoryCubit>(context).getCategory();
          GoRouter.of(context).pop();
        }
        if (state is ProductDetailsFailure) {
          ToastHelper.showError(
            context,
            message: state.errMessage,
            l10n: AppLocalizations.of(context)!,
          );
        }
      },
      builder: (context, state) {
        if (state is ProductDetailsSuccess) {
          return ProductDetailsBody(product: state.product);
        }
        return const CustomProductDetailsShimmer();
      },
    );
  }
}
