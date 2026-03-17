import 'package:dio/dio.dart';
import 'package:test_app/consts/api_consts.dart';

class ApiServices {
  final Dio dio;

  ApiServices({required this.dio});

  Future<Map<String, dynamic>> getProducts(String endPoint) async {
    var respone = await dio.get(ApiConsts.baseUrl + endPoint);

    return respone.data;
  }

  Future<Map<String, dynamic>> getProductsbyCategory(String category) async {
    var respone = await dio.get('${ApiConsts.baseUrl}?title=$category');

    return respone.data;
  }
}
