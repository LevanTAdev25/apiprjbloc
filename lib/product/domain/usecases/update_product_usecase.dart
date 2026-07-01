import 'package:testapiprj/product/data/dto/update_production_dto.dart';
import 'package:testapiprj/product/domain/repositories/product_repository.dart';

class UpdateProductUseCase {
  final ProductRepository _productRepository;
  UpdateProductUseCase(this._productRepository);
  Future<void> call(UpdateProductionDto product) async {
    await _productRepository.updateProduct(product);
  }
}
