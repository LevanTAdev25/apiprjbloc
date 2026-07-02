import 'package:testapiprj/category/domain/entities/category.dart';
import 'package:testapiprj/product/data/dto/create_production_dto.dart';
import 'package:testapiprj/product/data/dto/update_production_dto.dart';
import 'package:testapiprj/product/domain/entities/product.dart';

abstract class ProductRepository {
  Future<List<Product>> getProductLists({
    required int page,
    required int limit,
    int? categoryId,
  });
  Future<void> addProduct(CreateProductionDto product);
  Future<void> updateProduct(UpdateProductionDto product);
  Future<void> removeProduct(int id);
  Future<List<Category>> getCategoriesList();
}
