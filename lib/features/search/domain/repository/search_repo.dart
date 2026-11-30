import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/features/product/data/model/product_model.dart';
import 'package:dartz/dartz.dart';

abstract class SearchRepo {
  Future<Either<Failure, List<ProductModel>>> searchProducts();
}
