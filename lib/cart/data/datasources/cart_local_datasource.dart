import 'package:hive_flutter/hive_flutter.dart';
import 'package:testapiprj/cart/data/models/cart_model.dart';

import 'package:testapiprj/cart/domain/entities/cart.dart';

abstract class CartLocalDatasource {
  List<CartModel> getCartList();
  Future<void> addToCart(CartModel cart);
  Future<void> removeFromCart(int id);
  Future<void> increaseQuantity(CartModel cartModel);
  Future<void> decreaseQuantity(CartModel cartModel);
}

class CartLocalDatasourceImpl implements CartLocalDatasource {
  final Box<CartModel> _cartBox;
  CartLocalDatasourceImpl(this._cartBox);
  @override
  Future<void> addToCart(CartModel cartModel) async {
    try {
      final current = _cartBox.get(cartModel.id);
      if (current == null) {
        await _cartBox.put(cartModel.id, cartModel);
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  @override
  List<CartModel> getCartList() {
    // TODO: implement getCartList
    try {
      return _cartBox.values.toList();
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

  @override
  Future<void> decreaseQuantity(CartModel cartModel) async {
    try {
      final current = _cartBox.get(cartModel.id);
      if (current != null) {
        if (current.quantity > 1) {
          await _cartBox.put(
            current.id,
            current.copyWith(quantity: current.quantity - 1),
          );
        } else {
          await _cartBox.delete(current.id);
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  @override
  Future<void> increaseQuantity(CartModel cartModel) async {
    try {
      final current = _cartBox.get(cartModel.id);
      if (current != null) {
        if (current.quantity < current.stock) {
          await _cartBox.put(
            current.id,
            current.copyWith(quantity: current.quantity + 1),
          );
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }
}
