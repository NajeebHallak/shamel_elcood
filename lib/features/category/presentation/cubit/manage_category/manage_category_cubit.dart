import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/features/category/data/model/category_model.dart';
import 'package:al_attrash/features/category/domain/repository/category_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:meta/meta.dart';

part 'manage_category_state.dart';

class ManageCategoryCubit extends Cubit<ManageCategoryState> {
  final CategoryRepo categoryRepo;

  ManageCategoryCubit(this.categoryRepo) : super(ManageCategoryInitial());

  Future<void> addCategory({required String name, String? description}) async {
    emit(ManageCategoryLoading());
    Either<Failure, CategoryModel> result = await categoryRepo.addCategory(
      name: name,
      description: description,
    );

    if (isClosed) return;

    result.fold(
      (failure) {
        if (!isClosed) emit(ManageCategoryFailure(failure.errorMassage));
      },
      (category) {
        if (!isClosed) emit(AddCategorySuccess(category));
      },
    );
  }

  Future<void> updateCategory({
    required dynamic categoryId,
    required String name,
    String? description,
  }) async {
    emit(ManageCategoryLoading());
    Either<Failure, Unit> result = await categoryRepo.updateCategory(
      categoryId: categoryId,
      name: name,
      description: description,
    );

    if (isClosed) return;

    result.fold(
      (failure) {
        if (!isClosed) emit(ManageCategoryFailure(failure.errorMassage));
      },
      (_) {
        if (!isClosed) emit(UpdateCategorySuccess());
      },
    );
  }

  Future<void> deleteCategory({required dynamic categoryId}) async {
    emit(ManageCategoryLoading());
    Either<Failure, Unit> result = await categoryRepo.deleteCategory(
      categoryId: categoryId,
    );

    if (isClosed) return;

    result.fold(
      (failure) {
        if (!isClosed) emit(ManageCategoryFailure(failure.errorMassage));
      },
      (_) {
        if (!isClosed) emit(DeleteCategorySuccess());
      },
    );
  }
}
