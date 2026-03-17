import 'package:dartz/dartz.dart';
import 'package:test_app/core/services/api_error_handle.dart';
import 'package:test_app/features/home_page/data/models/product_model.dart';

abstract class HomeRepo {
  Future<Either<Failure , List<ProductModel>>> getProducts();
  Future<Either<Failure, List<ProductModel>>> getProductsbyCategory();
}


