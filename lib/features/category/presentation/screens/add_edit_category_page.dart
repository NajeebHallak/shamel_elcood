import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/utils/toast_helper.dart';
import 'package:al_attrash/features/category/data/model/category_model.dart';
import 'package:al_attrash/features/category/presentation/cubit/featured_category/featured_category_cubit.dart';
import 'package:al_attrash/features/category/presentation/cubit/manage_category/manage_category_cubit.dart';
import 'package:al_attrash/features/category/presentation/widgets/add_edit_category_body.dart';
import 'package:al_attrash/features/product/presentation/widgets/add_edit_product_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AddEditCategoryPage extends StatelessWidget {
  final CategoryModel? categoryModel;

  const AddEditCategoryPage({super.key, this.categoryModel});

  bool get isEditing => categoryModel != null;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AddEditAppBar(
        colorScheme: colorScheme,
        context: context,
        text: isEditing ? 'تعديل بيانات القسم' : 'إضافة قسم جديد',
      ),
      body: BlocConsumer<ManageCategoryCubit, ManageCategoryState>(
        listener: (context, state) {
          if (state is AddCategorySuccess || state is UpdateCategorySuccess) {
            ToastHelper.showSuccess(
              context,
              message: isEditing
                  ? 'تم تحديث بيانات القسم بنجاح'
                  : 'تمت إضافة القسم الجديد بنجاح',
              l10n: AppLocalizations.of(context)!,
            );
            context.pop(true);
            BlocProvider.of<FeaturedCategoryCubit>(context).getCategory();
          } else if (state is ManageCategoryFailure) {
            ToastHelper.showError(
              context,
              message: state.errorMessage,
              l10n: AppLocalizations.of(context)!,
            );
          }
        },
        builder: (context, state) {
          final isLoading = state is ManageCategoryLoading;

          return AddEditCategoryBody(
            categoryModel: categoryModel,
            isLoading: isLoading,
          );
        },
      ),
    );
  }
}
