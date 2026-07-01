import 'package:testapiprj/category/data/datasources/category_remote_datasource.dart';
import 'package:testapiprj/category/data/models/category_model.dart';

import 'package:testapiprj/category/domain/entities/category.dart';
import 'package:testapiprj/category/domain/repositories/category_repository.dart';

class CategoryRepositoryImpl extends CategoryRepository {
  CategoryRemoteDatasource _categoryRemoteDatasource;
  CategoryRepositoryImpl(this._categoryRemoteDatasource);
  @override
  Future<void> addCategory(Category category) async {
    final CategoryModel categoryModel = CategoryModel(
      id: category.id,
      name: category.name,
      createAt: category.createAt,
      updateAt: category.updateAt,
      status: category.status,
    );
    await _categoryRemoteDatasource.addCategory(categoryModel);
  }

  @override
  Future<List<Category>> getCategory() async {
    return await _categoryRemoteDatasource.getCategory();
  }

  @override
  Future<void> removeCategory(int id) async {
    await _categoryRemoteDatasource.removeCategory(id);
  }

  @override
  Future<void> updateCategory() async {
    // TODO: implement updateCategory
  }
}
