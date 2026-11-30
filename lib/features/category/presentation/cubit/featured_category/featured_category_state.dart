part of 'featured_category_cubit.dart';

@immutable
abstract class FeaturedCategoryState {}

class CategoryCubitInitial extends FeaturedCategoryState {}

class CategoryCubitLoading extends FeaturedCategoryState {}

class CategoryCubitSuccess extends FeaturedCategoryState {
  final List<CategoryModel> categoryModel;
  CategoryCubitSuccess(this.categoryModel);
}

class CategoryCubitFailure extends FeaturedCategoryState {
  final String errorMessage;
  CategoryCubitFailure(this.errorMessage);
}

// Aliases for compatibility
typedef CategoryCuibitInitial = CategoryCubitInitial;
typedef CategoryCuibitLoding = CategoryCubitLoading;
typedef CategoryCuibitSuccess = CategoryCubitSuccess;
typedef CategoryCuibitFailure = CategoryCubitFailure;
