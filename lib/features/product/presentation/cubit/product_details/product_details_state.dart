part of 'product_details_cubit.dart';

@immutable
abstract class ProductDetailsState {}

class ProductDetailsInitial extends ProductDetailsState {}

class ProductDetailsLoading extends ProductDetailsState {}

class ProductDetailsSuccess extends ProductDetailsState {
  final ProductModel product;
  ProductDetailsSuccess(this.product);
}

class ProductDetailsFailure extends ProductDetailsState {
  final String errMessage;
  ProductDetailsFailure(this.errMessage);
}

class DeleteProductSuccess extends ProductDetailsState {}

// Aliases for compatibility
typedef ProductdetailsState = ProductDetailsState;
typedef ProductdetailsInitial = ProductDetailsInitial;
