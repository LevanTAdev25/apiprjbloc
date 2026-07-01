import 'package:testapiprj/cart/domain/entities/cart.dart';

sealed class CartState {}

class CartInitial extends CartState {}

class Cartloading extends CartState {}

class CartSuccess extends CartState {
  final List<Cart> cartList;
  final int totalQuantity;
  CartSuccess(this.cartList, {this.totalQuantity = 0});
}

class CartEmpty extends CartState {}

class CartFailed extends CartState {
  final String message;
  CartFailed(this.message);
}
