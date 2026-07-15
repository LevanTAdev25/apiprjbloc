import 'package:testapiprj/cart/domain/entities/cart.dart';

enum CartStatus { initial, loading, success, empty, failure }

class CartState {
  final CartStatus status;
  final List<Cart>? cartList;
  final int totalQuantity;
  final double totalPrice;
  final String errorMessage;
  CartState({
    required this.status,
    this.cartList,
    this.totalQuantity = 0,
    this.totalPrice = 0,
    this.errorMessage = "",
  });
  CartState copyWith({
    CartStatus? status,
    List<Cart>? cartList,
    int? totalQuantity,
    double? totalPrice,
    String? errorMessage,
  }) {
    return CartState(
      status: status ?? this.status,
      cartList: cartList ?? this.cartList,
      totalQuantity: totalQuantity ?? this.totalQuantity,
      totalPrice: totalPrice ?? this.totalPrice,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
