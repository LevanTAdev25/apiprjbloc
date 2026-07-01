import 'package:testapiprj/product/domain/entities/product.dart';
import 'package:testapiprj/product/domain/repositories/product_repository.dart';

class GetProductUseCase {
  final ProductRepository _productRepository;
  GetProductUseCase(this._productRepository);
  Future<List<Product>> call({
    required int page,
    required int limit,
    int? categoryId,
  }) async {
    return await _productRepository.getProductLists(
      page: page,
      limit: limit,
      categoryId: categoryId,
    );
  }
}
