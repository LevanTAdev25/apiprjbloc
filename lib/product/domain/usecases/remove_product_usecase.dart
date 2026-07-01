import 'package:testapiprj/product/domain/repositories/product_repository.dart';

class RemoveProductUseCase {
  final ProductRepository _productRepository;
  RemoveProductUseCase(this._productRepository);
  Future<void> call(int id) async {
    await _productRepository.removeProduct(id);
  }
}
