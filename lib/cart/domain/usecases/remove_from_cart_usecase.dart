import 'package:testapiprj/cart/domain/repositories/cart_repository.dart';

class RemoveFromCartUseCase {
  CartRepository _cartRepository;
  RemoveFromCartUseCase(this._cartRepository);
  Future<void> call(int id) async {
    await _cartRepository.removeFromCart(id);
  }
}
