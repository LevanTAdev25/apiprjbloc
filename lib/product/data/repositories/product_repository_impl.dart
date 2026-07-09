import 'package:testapiprj/category/domain/entities/category.dart';
import 'package:testapiprj/product/data/datasources/product_remote_datasource.dart';
import 'package:testapiprj/product/data/dto/create_production_dto.dart';
import 'package:testapiprj/product/data/dto/update_production_dto.dart';
import 'package:testapiprj/product/domain/entities/product.dart';
import 'package:testapiprj/product/domain/repositories/product_repository.dart';

class ProductRepositoryImpl extends ProductRepository {
  final ProductRemoteDatasource _productRemoteDatasource;
  ProductRepositoryImpl(this._productRemoteDatasource);
  @override
  Future<void> addProduct(CreateProductionDto product) async {
    await _productRemoteDatasource.addProduct(product);
  }

  @override
  Future<void> removeProduct(int id) async {
    await _productRemoteDatasource.removeProduct(id);
  }

  @override
  Future<List<Product>> getProductLists({
    required int page,
    required int limit,
    int? categoryId,
  }) async {
    return await _productRemoteDatasource.getProductLists(
      page: page,
      limit: limit,
      categoryId: categoryId,
    );
  }

  @override
  Future<void> updateProduct(UpdateProductionDto product) async {
    await _productRemoteDatasource.updateProduct(product);
  }

  @override
  Future<List<Category>> getCategoriesList() async {
    return await _productRemoteDatasource.getCategoriesList();
  }
}
