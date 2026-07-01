import 'package:testapiprj/product/data/dto/create_production_dto.dart';

import 'package:testapiprj/product/domain/repositories/product_repository.dart';

class AddProductUseCase {
  final ProductRepository _productRepository;
  AddProductUseCase(this._productRepository);
  Future<void> call(CreateProductionDto product) async {
    await _productRepository.addProduct(product);
  }
}
