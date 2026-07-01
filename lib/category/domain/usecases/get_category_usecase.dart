import 'package:testapiprj/category/domain/entities/category.dart';
import 'package:testapiprj/category/domain/repositories/category_repository.dart';

class GetCategoryUsecase {
  final CategoryRepository _categoryRepository;
  GetCategoryUsecase(this._categoryRepository);
  Future<List<Category>> call() async {
    final result = await _categoryRepository.getCategory();
    return result;
  }
}
