import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:test_app/consts/api_consts.dart';
import 'package:test_app/core/services/api_error_handle.dart';
import 'package:test_app/core/services/api_services.dart';
import 'package:test_app/features/home_page/data/models/product_model.dart';
import 'package:test_app/features/home_page/domain/repositories/home_repo.dart';

class HomeRepoImpl extends HomeRepo {
  final ApiServices apiServices;

  HomeRepoImpl({required this.apiServices});

  @override
  Future<Either<Failure, List<ProductModel>>> getProducts() async {
    try {
      var data = await apiServices.getProducts(ApiConsts.endPoint);
      var products = (data['products'] as List)
          .map((e) => ProductModel.fromJson(e))
          .toList();
      return Right(products);
    } on DioException catch (e) {
      return Left(ServerFailure.fromDioError(e));
    } on Exception catch (e) {
      return Left(ServerFailure.fromStatusCode(e.hashCode));
    } catch (e) {
      return Left(ServerFailure('Something went wrong'));
    }
  }

  @override
  Future<Either<Failure, List<ProductModel>>> getProductsbyCategory(String category) {
     try {
      var data = await apiServices.getProductsbyCategory( category);
      var products = (data['products'] as List)
          .map((e) => ProductModel.fromJson(e))
          .toList();
      return Right(products);
    } on DioException catch (e) {
      return Left(ServerFailure.fromDioError(e));
    } on Exception catch (e) {
      return Left(ServerFailure.fromStatusCode(e.hashCode));
    } catch (e) {
      return Left(ServerFailure('Something went wrong'));
    }
  }
}
