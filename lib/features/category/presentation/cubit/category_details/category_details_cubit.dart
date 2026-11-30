import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/features/category/data/model/category_model.dart';
import 'package:al_attrash/features/category/domain/repository/category_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:meta/meta.dart';

part 'category_details_state.dart';

class CategoryDetailsCubit extends Cubit<CategoryDetailsState> {
  final CategoryRepo categoryRepo;

  CategoryDetailsCubit(this.categoryRepo) : super(CategoryDetailsInitial());

  CategoryModel? currentCategory;

  Future<void> getCategoryDetails({required dynamic categoryId}) async {
    emit(CategoryDetailsLoading());
    final String categoryName = categoryId.toString();

    Either<Failure, CategoryModel> result = await categoryRepo
        .fetchCategoryDetails(categoryName: categoryName);

    result.fold(
      (failure) {
        if (!isClosed) {
          emit(CategoryDetailsFailure(failure.errorMassage));
        }
      },
      (category) {
        currentCategory = category;
        if (!isClosed) {
          emit(CategoryDetailsSuccess(category));
        }
      },
    );
  }

  Future<void> deleteCategory(dynamic categoryId) async {
    emit(CategoryDetailsLoading());
    final result = await categoryRepo.deleteCategory(categoryId: categoryId);
    result.fold(
      (failure) {
        if (!isClosed) emit(CategoryDetailsFailure(failure.errorMassage));
      },
      (_) {
        if (!isClosed) emit(DeleteDetailsCategorySuccess());
      },
    );
  }
}
