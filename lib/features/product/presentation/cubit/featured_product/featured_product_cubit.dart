import 'package:al_attrash/core/errors/failure.dart' show Failure;
import 'package:al_attrash/features/product/data/model/product_model.dart';
import 'package:al_attrash/features/product/domain/repository/product_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart' show Either;
import 'package:meta/meta.dart';

part 'featured_product_state.dart';

class FeaturedProductCubit extends Cubit<FeaturedProductState> {
  FeaturedProductCubit(this.productRepo) : super(FeaturedProductInitial());
  final ProductRepo productRepo;
  List<ProductModel> product = [];
  List<ProductModel> allProducts = [];

  /// 🌟 القسم النشط حالياً (null يعني "الكل")
  String? selectedCategoryName;

  /// جلب المنتجات حسب القسم (باسم القسم أو معرّفه)
  Future<void> getProduct({dynamic idCategody, String? categoryName}) async {
    final catName = categoryName ?? idCategody?.toString() ?? '';
    selectedCategoryName = catName;
    emit(FeaturedProductLoading());

    Either<Failure, List<ProductModel>> result = await productRepo
        .fetchProductsByCategory(categoryName: catName);

    result.fold(
      (failure) {
        if (!isClosed) emit(FeaturedProductFailure(failure.errorMassage));
      },
      (productModel) {
        product = productModel;
        if (!isClosed) emit(FeaturedProductSuccess(product));
      },
    );
  }

  /// جلب جميع المنتجات (تحديد الكل)
  Future<void> getAllProducts() async {
    selectedCategoryName = null;
    emit(FetchAllProductsLoading());

    Either<Failure, List<ProductModel>> result = await productRepo
        .fetchAllProducts();

    result.fold(
      (failure) {
        if (!isClosed) emit(FetchAllProductsFailure(failure.errorMassage));
      },
      (products) {
        allProducts = products;
        if (!isClosed) emit(FetchAllProductsSuccess(allProducts));
      },
    );
  }
}

// Alias for backward compatibility
typedef FeathredProductCubit = FeaturedProductCubit;
