import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';

final class GetCategoriesApi {
  static final GetCategoriesApi _singleton = GetCategoriesApi._internal();
  GetCategoriesApi._internal();
  static GetCategoriesApi get instance => _singleton;

  Future<Map> getCategories() async {
    try {
      Response response = await getHttp(Endpoints.getAllCategories());
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map data = {
          "status": true,
          "data": json.decode(json.encode(response.data)),
        };
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      rethrow;
    }
  }
}
