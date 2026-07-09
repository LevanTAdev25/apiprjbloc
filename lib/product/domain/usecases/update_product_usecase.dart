import 'package:testapiprj/base/base_usecase.dart';
import 'package:testapiprj/product/data/dto/update_production_dto.dart';
import 'package:testapiprj/product/domain/repositories/product_repository.dart';

class UpdateProductUseCase extends BaseUseCase<void, UpdateProductionDto> {
  final ProductRepository _productRepository;
  UpdateProductUseCase(this._productRepository);
  @override
  Future<void> call(UpdateProductionDto product) async {
    await _productRepository.updateProduct(product);
  }
}
