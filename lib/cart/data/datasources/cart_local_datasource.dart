import 'package:hive_flutter/hive_flutter.dart';
import 'package:testapiprj/cart/data/models/cart_model.dart';

import 'package:testapiprj/cart/domain/entities/cart.dart';

abstract class CartLocalDatasource {
  List<Cart> getCartList();
  Future<void> addToCart(CartModel cart);
  Future<void> removeFromCart(int id);
}

class CartLocalDatasourceImpl implements CartLocalDatasource {
  final Box _cartBox;
  CartLocalDatasourceImpl(this._cartBox);
  @override
  Future<void> addToCart(CartModel cart) async {
    try {
      await _cartBox.put(cart.id, cart);
    } catch (e) {
      throw Exception(e);
    }
  }

  @override
  List<Cart> getCartList() {
    // TODO: implement getCartList
    try {
      return _cartBox.values.toList() as List<Cart>;
    } catch (e) {
      throw Exception(e);
    }
  }

  @override
  Future<void> removeFromCart(int id) async {
    try {
      await _cartBox.delete(id);
    } catch (e) {
      throw Exception(e);
    }
  }
}
