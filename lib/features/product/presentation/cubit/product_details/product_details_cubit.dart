import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/features/product/data/model/product_model.dart';
import 'package:al_attrash/features/product/domain/repository/product_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:meta/meta.dart';

part 'product_details_state.dart';

class ProductDetailsCubit extends Cubit<ProductDetailsState> {
  final ProductRepo productRepo;

  ProductDetailsCubit(this.productRepo) : super(ProductDetailsInitial());

  Future<void> fetchProductDetails({required int productId}) async {
    emit(ProductDetailsLoading());
    Either<Failure, ProductModel> result = await productRepo.fetchProductDetails(
      productId: productId,
    );

    if (isClosed) return;

    result.fold(
      (failure) {
        if (!isClosed) emit(ProductDetailsFailure(failure.errorMassage));
      },
      (product) {
        if (!isClosed) emit(ProductDetailsSuccess(product));
      },
    );
  }

  Future<void> deleteProduct(int productId) async {
    if (!isClosed) emit(ProductDetailsLoading());

    Either<Failure, Unit> result = await productRepo.deleteProduct(productId);

    if (isClosed) return;

    result.fold(
      (failure) => emit(ProductDetailsFailure(failure.errorMassage)),
      (_) => emit(DeleteProductSuccess()),
    );
  }
}

// Alias for compatibility
typedef ProductdetailsCubit = ProductDetailsCubit;
