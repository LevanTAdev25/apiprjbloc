import 'package:testapiprj/category/domain/entities/category.dart';
import 'package:testapiprj/category/domain/repositories/category_repository.dart';

class UpdateCategoryUseCase {
  final CategoryRepository _categoryRepository;
  UpdateCategoryUseCase(this._categoryRepository);
  Future<void> call(Category catgeory) async {
    await _categoryRepository.updateCategory();
  }
}
