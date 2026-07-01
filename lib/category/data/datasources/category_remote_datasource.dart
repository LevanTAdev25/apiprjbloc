import 'package:dio/dio.dart';
import 'package:testapiprj/api/config.dart';
import 'package:testapiprj/category/data/models/category_model.dart';

import 'package:testapiprj/exception/unauthorized_exception.dart';

abstract class CategoryRemoteDatasource {
  Future<List<CategoryModel>> getCategory();
  Future<void> addCategory(CategoryModel category);
  Future<void> updateCategory();
  Future<void> removeCategory(int id);
}

class CategoryRemoteDatasourceImpl implements CategoryRemoteDatasource {
  @override
  Future<void> addCategory(CategoryModel category) async {
    // TODO: implement addCategory
    try {
      await DataApi().dio.post("/categories", data: {'name': category.name});
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw UnauthorizedException();
      }
      if (e.response?.statusCode == 400) {
        final serverMessage =
            e.response?.data['message'] ?? 'Dữ liệu không hợp lệ';
        print("Throw Exception: $serverMessage");
        throw Exception(serverMessage);
      }
      rethrow;
    }
  }

  @override
  Future<List<CategoryModel>> getCategory() async {
    try {
      final response = await DataApi().dio.get("/categories");
      final listCategory = response.data['data'] as List;
      final List<CategoryModel> result = [];
      for (final i in listCategory) {
        result.add(CategoryModel.fromJson(i));
      }
      return result;
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw UnauthorizedException();
      }

      if (e.response?.statusCode == 400) {
        final serverMessage =
            e.response?.data['message'] ?? 'Dữ liệu không hợp lệ';
        throw Exception(serverMessage);
      }
      rethrow;
    }
  }

  @override
  Future<void> removeCategory(int id) async {
    try {
      await DataApi().dio.delete('/categories/${id}');
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw UnauthorizedException();
      }
    } catch (e) {}
  }

  @override
  Future<void> updateCategory() {
    // TODO: implement updateCategory
    throw UnimplementedError();
  }
}
