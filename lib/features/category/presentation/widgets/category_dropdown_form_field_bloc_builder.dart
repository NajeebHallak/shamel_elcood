import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/features/category/data/model/category_model.dart';
import 'package:al_attrash/features/category/presentation/cubit/featured_category/featured_category_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CategoryDropdownFormFieldBlocBuilder extends StatelessWidget {
  const CategoryDropdownFormFieldBlocBuilder({
    super.key,
    required this.selectedCategoryId,
    required this.isLoading,
    required this.onChanged,
  });

  final dynamic selectedCategoryId;
  final bool isLoading;
  final ValueChanged<dynamic> onChanged;

  @override
  Widget build(BuildContext context) {
    ColorScheme colorScheme = Theme.of(context).colorScheme;

    return BlocBuilder<FeaturedCategoryCubit, FeaturedCategoryState>(
      builder: (context, state) {
        List<CategoryModel> categories = [];
        bool isCategoryLoading = state is CategoryCubitLoading;

        if (state is CategoryCubitSuccess) {
          categories = state.categoryModel;
        } else {
          categories = BlocProvider.of<FeaturedCategoryCubit>(context).category;
        }

        return CategoryDropdownFormField(
          selectedCategoryId: selectedCategoryId,
          colorScheme: colorScheme,
          categories: categories,
          isLoading: isLoading,
          isCategoryLoading: isCategoryLoading,
          onChanged: onChanged,
        );
      },
    );
  }
}

class CategoryDropdownFormField extends StatelessWidget {
  const CategoryDropdownFormField({
    super.key,
    required this.selectedCategoryId,
    required this.colorScheme,
    required this.categories,
    required this.isLoading,
    required this.isCategoryLoading,
    required this.onChanged,
  });

  final dynamic selectedCategoryId;
  final ColorScheme colorScheme;
  final List<CategoryModel> categories;
  final bool isLoading;
  final bool isCategoryLoading;
  final ValueChanged<dynamic> onChanged;

  @override
  Widget build(BuildContext context) {
    final selectedValue = selectedCategoryId?.toString();
    final bool valueExists = categories.any((cat) => cat.name == selectedValue);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'القسم المخصص',
          style: AppTextStyle.textStyleTitleBold(
            context,
          ).copyWith(fontSize: 14.rW),
        ),
        AppGap.h8,
        DropdownButtonFormField<String>(
          initialValue: valueExists ? selectedValue : null,
          isExpanded: true,
          icon: Icon(
            Icons.keyboard_arrow_down_rounded,
            color: colorScheme.primary,
          ),
          items: categories.map((cat) {
            return DropdownMenuItem<String>(
              value: cat.name,
              child: Text(cat.displayName),
            );
          }).toList(),
          onChanged: isLoading || isCategoryLoading ? null : onChanged,
          validator: (val) => val == null ? 'يرجى اختيار القسم' : null,
          decoration: InputDecoration(
            hintText: isCategoryLoading
                ? 'جاري تحميل الأقسام...'
                : 'اختر القسم',
            prefixIcon: Icon(
              Icons.category_outlined,
              color: colorScheme.primary,
            ),
            filled: true,
            fillColor: colorScheme.surfaceContainerHighest.withValues(
              alpha: 0.25,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.rH),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }
}
