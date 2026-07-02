import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:testapiprj/api/config.dart';
import 'package:testapiprj/category/data/models/category_model.dart';

import 'package:testapiprj/exception/unauthorized_exception.dart';
import 'package:testapiprj/product/data/dto/create_production_dto.dart';
import 'package:testapiprj/product/data/dto/update_production_dto.dart';
import 'package:testapiprj/product/data/models/product_model.dart';

abstract class ProductRemoteDatasource {
  Future<List<ProductModel>> getProductLists({
    required int page,
    required int limit,
    int? categoryId,
  });
  Future<void> addProduct(CreateProductionDto product);
  Future<void> updateProduct(UpdateProductionDto product);
  Future<void> removeProduct(int id);
  Future<List<CategoryModel>> getCategoriesList();
}

class ProductRemoteDatasourceImpl implements ProductRemoteDatasource {
  @override
  Future<void> addProduct(CreateProductionDto product) async {
    try {
      await DataApi().dio.post(
        "/products",
        data: CreateProductionDto.toJson(product),
      );
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw UnauthorizedException();
      }
      if (e.response?.statusCode == 400) {
        final message =
            e.response?.data['message'].toString() ?? "Dữ liệu không hợp lệ";

        throw Exception(message);
      }
      rethrow;
    }
  }

  @override
  Future<void> removeProduct(int id) async {
    // TODO: implement deleteProduct
    try {
      await DataApi().dio.delete("/products/$id");
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw UnauthorizedException();
      }
      if (e.response?.statusCode == 400) {
        final message = e.response?.data['message'] ?? "Dữ liệu không hợp lệ";
        throw Exception(message);
      }
      rethrow;
    }
  }

  @override
  Future<List<ProductModel>> getProductLists({
    required int page,
    required int limit,
    int? categoryId,
  }) async {
    // TODO: implement getProductLists
    try {
      final response = await DataApi().dio.get(
        "/products",
        queryParameters: {
          "page": page,
          "limit": limit,
          if (categoryId != null) "categrory_id": categoryId,
        },
      );

      final List<ProductModel> productsList = [];
      final productsFromJson = response.data['data'] as List? ?? [];
      for (final value in productsFromJson) {
        productsList.add(ProductModel.fromJson(value));
      }
      return productsList;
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
  Future<void> updateProduct(UpdateProductionDto product) async {
    try {
      final updateProduct = UpdateProductionDto.toJson(product);
      await DataApi().dio.put("/products/${product.id}", data: updateProduct);
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw UnauthorizedException();
      }
      if (e.response?.statusCode == 400) {
        final message = e.response?.data['message'] ?? "Dữ liệu không hợp lệ";
        throw Exception(message);
      }
    }
  }

  @override
  Future<List<CategoryModel>> getCategoriesList() async {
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
        final message = e.response?.data['message'] ?? "Dữ liệu không hợp lệ";
        throw Exception(message);
      }
      rethrow;
    }
  }
}
