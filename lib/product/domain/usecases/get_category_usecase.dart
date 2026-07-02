import 'package:testapiprj/base/base_usecase.dart';
import 'package:testapiprj/category/domain/entities/category.dart';
import 'package:testapiprj/product/domain/repositories/product_repository.dart';

class GetCategoryUseCase extends BaseUseCase<List<Category>, NoParams> {
  ProductRepository _productRepository;
  GetCategoryUseCase(this._productRepository);
  @override
  Future<List<Category>> call(NoParams params) async {
    return await _productRepository.getCategoriesList();
  }
}
