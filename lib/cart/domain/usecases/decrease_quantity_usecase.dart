import 'package:testapiprj/cart/domain/entities/cart.dart';
import 'package:testapiprj/cart/domain/repositories/cart_repository.dart';

class DecreaseQuantityUseCase {
  CartRepository _cartRepository;
  DecreaseQuantityUseCase(this._cartRepository);
  Future<void> call(Cart cart) async {
    await _cartRepository.decreaseQuantity(cart);
  }
}
