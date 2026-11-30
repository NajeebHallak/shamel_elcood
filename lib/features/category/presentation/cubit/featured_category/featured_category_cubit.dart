import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/features/category/data/model/category_model.dart';
import 'package:al_attrash/features/category/domain/repository/category_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:meta/meta.dart';

part 'featured_category_state.dart';

class FeaturedCategoryCubit extends Cubit<FeaturedCategoryState> {
  FeaturedCategoryCubit(this.categoryRepo) : super(CategoryCubitInitial());
  final CategoryRepo categoryRepo;
  List<CategoryModel> category = [];

  Future<void> getCategory() async {
    emit(CategoryCubitLoading());
    Either<Failure, List<CategoryModel>> result =
        await categoryRepo.fetchCategories();
    result.fold(
      (failure) {
        if (!isClosed) emit(CategoryCubitFailure(failure.errorMassage));
      },
      (categoryModel) {
        category = categoryModel;
        if (!isClosed) emit(CategoryCubitSuccess(categoryModel));
      },
    );
  }
}

// Alias for compatibility
typedef FeaturedCategoryCuibit = FeaturedCategoryCubit;
