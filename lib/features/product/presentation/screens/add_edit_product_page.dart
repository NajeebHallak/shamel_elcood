import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/utils/toast_helper.dart';
import 'package:al_attrash/features/category/presentation/cubit/featured_category/featured_category_cubit.dart';
import 'package:al_attrash/features/product/data/model/product_model.dart';
import 'package:al_attrash/features/product/presentation/cubit/manage_product/manage_product_cubit.dart';
import 'package:al_attrash/features/product/presentation/widgets/add_edit_product_app_bar.dart';
import 'package:al_attrash/features/product/presentation/widgets/add_edit_product_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AddEditProductPage extends StatelessWidget {
  final ProductModel? productModel;

  const AddEditProductPage({super.key, this.productModel});
  bool get isEditing => productModel != null;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return SafeArea(
      child: Scaffold(
        backgroundColor: colorScheme.surface,
        appBar: AddEditAppBar(
          colorScheme: colorScheme,
          context: context,
          text: isEditing ? 'تعديل بيانات المنتج' : 'إضافة منتج جديد',
        ),
        body: BlocConsumer<ManageProductCubit, ManageProductState>(
          listener: (context, state) {
            if (state is AddProductSuccess || state is UpdateProductSuccess) {
              ToastHelper.showSuccess(
                context,
                message: isEditing
                    ? 'تم تحديث بيانات المنتج بنجاح'
                    : 'تمت إضافة المنتج الجديد بنجاح',
                l10n: AppLocalizations.of(context)!,
              );

              BlocProvider.of<FeaturedCategoryCubit>(context).getCategory();

              context.pop(true);
            } else if (state is ManageProductFailure) {
              ToastHelper.showError(
                context,
                message: state.errorMessage,
                l10n: AppLocalizations.of(context)!,
              );
            }
          },
          builder: (context, state) {
            final isLoading = state is ManageProductLoading;

            return AddEditProductBody(
              productModel: productModel,
              isLoading: isLoading,
            );
          },
        ),
      ),
    );
  }
}
