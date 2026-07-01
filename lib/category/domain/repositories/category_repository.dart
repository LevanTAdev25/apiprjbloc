import 'package:testapiprj/category/domain/entities/category.dart';

abstract class CategoryRepository {
  Future<List<Category>> getCategory();
  Future<void> addCategory(Category category);
  Future<void> updateCategory();
  Future<void> removeCategory(int id);
}
