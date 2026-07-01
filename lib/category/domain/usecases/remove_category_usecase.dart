import 'package:testapiprj/category/domain/repositories/category_repository.dart';

class RemoveCategoryUseCase {
  final CategoryRepository _categoryRepository;
  RemoveCategoryUseCase(this._categoryRepository);
  Future<void> call(int id) async {
    await _categoryRepository.removeCategory(id);
  }
}
