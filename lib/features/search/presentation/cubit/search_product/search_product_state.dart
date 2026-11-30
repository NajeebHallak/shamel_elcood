part of 'search_product_cubit.dart';

@immutable
abstract class SearchProductState {}

class SearchProductInitial extends SearchProductState {}

class SearchProductLoading extends SearchProductState {}

class SearchProductSuccess extends SearchProductState {
  final List<ProductModel> products;
  SearchProductSuccess(this.products);
}

class SearchProductFailure extends SearchProductState {
  final String errMessage;
  SearchProductFailure(this.errMessage);
}

// Aliases for compatibility
typedef SearchproductState = SearchProductState;
typedef SearchproductInitial = SearchProductInitial;
