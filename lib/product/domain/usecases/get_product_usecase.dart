import 'package:testapiprj/base/base_usecase.dart';
import 'package:testapiprj/base/params/get_products_param.dart';
import 'package:testapiprj/product/domain/entities/product.dart';
import 'package:testapiprj/product/domain/repositories/product_repository.dart';

class GetProductUseCase extends BaseUseCase<List<Product>, GetProductParams> {
  final ProductRepository _productRepository;
  GetProductUseCase(this._productRepository);
  @override
  Future<List<Product>> call(GetProductParams params) async {
    return await _productRepository.getProductLists(
      page: params.page,
      limit: params.limit,
      categoryId: params.categoryId,
    );
  }
}
