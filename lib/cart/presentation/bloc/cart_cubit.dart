import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testapiprj/cart/data/models/cart_model.dart';
import 'package:testapiprj/cart/domain/entities/cart.dart';
import 'package:testapiprj/cart/domain/usecases/add_to_cart_usecase.dart';
import 'package:testapiprj/cart/domain/usecases/get_cart_list_usecase.dart';
import 'package:testapiprj/cart/domain/usecases/remove_from_cart_usecase.dart';
import 'package:testapiprj/cart/presentation/bloc/cart_state.dart';

class CartCubit extends Cubit<CartState> {
  AddToCartUseCase _addToCartUseCase;
  GetCartListUseCase _getCartListUseCase;
  RemoveFromCartUseCase _removeFromCartUseCase;
  CartCubit({
    required this._addToCartUseCase,
    required this._getCartListUseCase,
    required this._removeFromCartUseCase,
  }) : super(CartInitial());
  void addToCart(CartModel cart) async {
    emit(Cartloading());
    try {
      await _addToCartUseCase(cart);
      getCartList();
    } catch (e) {
      emit(CartFailed(e.toString()));
    }
  }

  void getCartList() {
    emit(Cartloading());
    try {
      final cartList = _getCartListUseCase();

      if (cartList.isEmpty) {
        emit(CartSuccess(cartList));
        return;
      }
      emit(CartSuccess(cartList, totalQuantity: cartList.length));
    } catch (e) {
      emit(CartFailed(e.toString()));
    }
  }

  void removeFromCart(int id) async {
    try {
      await _removeFromCartUseCase(id);
      getCartList();
    } catch (e) {
      emit(CartFailed(e.toString()));
    }
  }
}
