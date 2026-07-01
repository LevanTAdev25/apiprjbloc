import 'package:testapiprj/cart/data/datasources/cart_local_datasource.dart';
import 'package:testapiprj/cart/data/models/cart_model.dart';
import 'package:testapiprj/cart/domain/entities/cart.dart';
import 'package:testapiprj/cart/domain/repositories/cart_repository.dart';

class CartRepositoryImpl extends CartRepository {
  CartLocalDatasource _cartLocalDatasource;
  CartRepositoryImpl(this._cartLocalDatasource);
  @override
  Future<void> addToCart(CartModel cart) async {
    await _cartLocalDatasource.addToCart(cart);
  }

  @override
  List<Cart> getCartList() {
    // TODO: implement getCartList
    return _cartLocalDatasource.getCartList();
  }

  @override
  Future<void> removeFromCart(int id) async {
    // TODO: implement removeFromCart
    await _cartLocalDatasource.removeFromCart(id);
  }
}
