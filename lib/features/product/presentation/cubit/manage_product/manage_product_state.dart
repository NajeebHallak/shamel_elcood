part of 'manage_product_cubit.dart';

@immutable
abstract class ManageProductState {}

final class ManageProductInitial extends ManageProductState {}

final class ManageProductLoading extends ManageProductState {}

final class AddProductSuccess extends ManageProductState {
  final ProductModel product;
  AddProductSuccess(this.product);
}

final class UpdateProductSuccess extends ManageProductState {}

final class DeleteProductSuccess extends ManageProductState {}

final class ManageProductFailure extends ManageProductState {
  final String errorMessage;
  ManageProductFailure(this.errorMessage);
}
