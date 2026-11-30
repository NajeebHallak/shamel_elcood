part of 'category_details_cubit.dart';

@immutable
abstract class CategoryDetailsState {}

final class CategoryDetailsInitial extends CategoryDetailsState {}

final class CategoryDetailsLoading extends CategoryDetailsState {}

final class CategoryDetailsFailure extends CategoryDetailsState {
  final String errorMessage;
  CategoryDetailsFailure(this.errorMessage);
}

final class CategoryDetailsSuccess extends CategoryDetailsState {
  final CategoryModel categoryModel;
  CategoryDetailsSuccess(this.categoryModel);
}

class DeleteDetailsCategorySuccess extends CategoryDetailsState {}
