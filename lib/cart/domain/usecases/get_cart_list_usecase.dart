import 'package:testapiprj/cart/domain/entities/cart.dart';
import 'package:testapiprj/cart/domain/repositories/cart_repository.dart';

class GetCartListUseCase {
  CartRepository _cartRepository;
  GetCartListUseCase(this._cartRepository);
  List<Cart> call() {
    return _cartRepository.getCartList();
  }
}
