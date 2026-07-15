import 'package:testapiprj/base/base_usecase.dart';
import 'package:testapiprj/cart/domain/entities/cart.dart';

import 'package:testapiprj/cart/domain/repositories/cart_repository.dart';

class AddToCartUseCase extends BaseUseCase<void, Cart> {
  CartRepository _cartRepository;
  AddToCartUseCase(this._cartRepository);
  @override
  Future<void> call(Cart cart) async {
    _cartRepository.addToCart(cart);
  }
}
