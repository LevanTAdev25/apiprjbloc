import 'package:testapiprj/base/base_usecase.dart';
import 'package:testapiprj/product/data/dto/create_production_dto.dart';

import 'package:testapiprj/product/domain/repositories/product_repository.dart';

class AddProductUseCase extends BaseUseCase<void, CreateProductionDto> {
  final ProductRepository _productRepository;
  AddProductUseCase(this._productRepository);
  @override
  Future<void> call(CreateProductionDto product) async {
    await _productRepository.addProduct(product);
  }
}
