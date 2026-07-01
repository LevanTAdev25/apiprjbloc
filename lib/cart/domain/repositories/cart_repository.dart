import 'package:testapiprj/cart/data/models/cart_model.dart';
import 'package:testapiprj/cart/domain/entities/cart.dart';

abstract class CartRepository {
  List<Cart> getCartList();
  Future<void> addToCart(CartModel cart);
  Future<void> removeFromCart(int id);
}
