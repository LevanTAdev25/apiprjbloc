import 'package:testapiprj/base/base_usecase.dart';
import 'package:testapiprj/cart/data/models/cart_model.dart';

import 'package:testapiprj/cart/domain/repositories/cart_repository.dart';

class AddToCartUseCase extends BaseUseCase<void, CartModel> {
  CartRepository _cartRepository;
  AddToCartUseCase(this._cartRepository);
  @override
  Future<void> call(CartModel cart) async {
    _cartRepository.addToCart(cart);
  }
}
