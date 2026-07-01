import 'package:hive_flutter/hive_flutter.dart';
import 'package:testapiprj/cart/data/models/cart_model.dart';

import 'package:testapiprj/cart/domain/entities/cart.dart';

late Box cartBox;

abstract class CartLocalDatasource {
  List<Cart> getCartList();
  Future<void> addToCart(CartModel cart);
  Future<void> removeFromCart(int id);
}

class CartLocalDatasourceImpl implements CartLocalDatasource {
  @override
  Future<void> addToCart(CartModel cart) async {
    try {
      await cartBox.put(cart.id, cart);
    } catch (e) {
      throw Exception(e);
    }
  }

  @override
  List<Cart> getCartList() {
    // TODO: implement getCartList
    try {
      return cartBox.values.toList() as List<Cart>;
    } catch (e) {
      throw Exception(e);
    }
  }

  @override
  Future<void> removeFromCart(int id) async {
    try {
      await cartBox.delete(id);
    } catch (e) {
      throw Exception(e);
    }
  }
}
