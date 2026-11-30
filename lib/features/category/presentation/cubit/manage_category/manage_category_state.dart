part of 'manage_category_cubit.dart';

@immutable
abstract class ManageCategoryState {}

class ManageCategoryInitial extends ManageCategoryState {}

class ManageCategoryLoading extends ManageCategoryState {}

class AddCategorySuccess extends ManageCategoryState {
  final CategoryModel category;
  AddCategorySuccess(this.category);
}

class UpdateCategorySuccess extends ManageCategoryState {}

class DeleteCategorySuccess extends ManageCategoryState {}

class ManageCategoryFailure extends ManageCategoryState {
  final String errorMessage;
  ManageCategoryFailure(this.errorMessage);
}
