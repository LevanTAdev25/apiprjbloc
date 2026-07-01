import 'package:testapiprj/category/domain/entities/category.dart';
import 'package:testapiprj/category/domain/repositories/category_repository.dart';

class AddCategoryUseCase {
  final CategoryRepository _categoryRepository;
  AddCategoryUseCase(this._categoryRepository);
  Future<void> call(Category category) async {
    await _categoryRepository.addCategory(category);
  }
}
