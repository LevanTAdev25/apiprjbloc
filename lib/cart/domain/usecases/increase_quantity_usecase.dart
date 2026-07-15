import 'package:testapiprj/cart/domain/entities/cart.dart';
import 'package:testapiprj/cart/domain/repositories/cart_repository.dart';

class IncreaseQuantityUseCase {
  CartRepository _cartRepository;
  IncreaseQuantityUseCase(this._cartRepository);
  Future<void> call(Cart cart) async {
    await _cartRepository.increaseQuantity(cart);
  }
}
