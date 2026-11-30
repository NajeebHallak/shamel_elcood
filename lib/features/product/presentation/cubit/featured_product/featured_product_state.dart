part of 'featured_product_cubit.dart';

@immutable
sealed class FeaturedProductState {}

final class FeaturedProductInitial extends FeaturedProductState {}

final class FeaturedProductLoading extends FeaturedProductState {}

final class FeaturedProductFailure extends FeaturedProductState {
  final String errorMessage;
  FeaturedProductFailure(this.errorMessage);
}

final class FeaturedProductSuccess extends FeaturedProductState {
  final List<ProductModel> product;
  FeaturedProductSuccess(this.product);
}

final class FetchAllProductsLoading extends FeaturedProductState {}

final class FetchAllProductsFailure extends FeaturedProductState {
  final String errorMessage;
  FetchAllProductsFailure(this.errorMessage);
}

final class FetchAllProductsSuccess extends FeaturedProductState {
  final List<ProductModel> products;
  FetchAllProductsSuccess(this.products);
}

// Aliases for backward compatibility with existing code
typedef FeathredProductState = FeaturedProductState;
typedef FeathredProductInitial = FeaturedProductInitial;
typedef FeathredProductLoadig = FeaturedProductLoading;
typedef FeathredProductFailure = FeaturedProductFailure;
typedef FeathredProductSuccess = FeaturedProductSuccess;
