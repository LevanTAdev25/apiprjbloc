import 'package:testapiprj/cart/domain/entities/cart.dart';

abstract class CartRepository {
  List<Cart> getCartList();
  Future<void> addToCart(Cart cart);
  Future<void> removeFromCart(int id);
  Future<void> increaseQuantity(Cart cart);
  Future<void> decreaseQuantity(Cart cart);
}
