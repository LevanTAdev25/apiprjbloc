import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testapiprj/cart/domain/entities/cart.dart';
import 'package:testapiprj/cart/domain/usecases/add_to_cart_usecase.dart';
import 'package:testapiprj/cart/domain/usecases/decrease_quantity_usecase.dart';
import 'package:testapiprj/cart/domain/usecases/get_cart_list_usecase.dart';
import 'package:testapiprj/cart/domain/usecases/increase_quantity_usecase.dart';
import 'package:testapiprj/cart/domain/usecases/remove_from_cart_usecase.dart';
import 'package:testapiprj/cart/presentation/bloc/cart_state.dart';

class CartCubit extends Cubit<CartState> {
  final AddToCartUseCase _addToCartUseCase;
  final GetCartListUseCase _getCartListUseCase;
  final RemoveFromCartUseCase _removeFromCartUseCase;
  final IncreaseQuantityUseCase _increaseQuantityUseCase;
  final DecreaseQuantityUseCase _decreaseQuantityUseCase;
  late List<Cart> tempCartList;
  CartCubit(
    this._addToCartUseCase,
    this._getCartListUseCase,
    this._removeFromCartUseCase,
    this._increaseQuantityUseCase,
    this._decreaseQuantityUseCase,
  ) : super(CartState(status: CartStatus.initial)) {
    getCartList();
  }
  void addToCart(Cart cart) async {
    emit(state.copyWith(status: CartStatus.loading));
    try {
      await _addToCartUseCase(cart);
      getCartList();
    } catch (e) {
      emit(
        state.copyWith(status: CartStatus.failure, errorMessage: e.toString()),
      );
    }
  }

  void getCartList() {
    emit(state.copyWith(status: CartStatus.loading));
    try {
      final cartList = _getCartListUseCase();
      tempCartList = cartList;
      calculateTotalPrice();
      if (cartList.isEmpty) {
        emit(
          state.copyWith(
            status: CartStatus.success,
            cartList: [],
            totalQuantity: 0,
          ),
        );
        return;
      }
      emit(
        state.copyWith(
          status: CartStatus.success,
          cartList: cartList,
          totalQuantity: cartList.length,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(status: CartStatus.failure, errorMessage: e.toString()),
      );
    }
  }

  void removeFromCart(int id) async {
    try {
      await _removeFromCartUseCase(id);
      getCartList();
    } catch (e) {
      emit(
        state.copyWith(status: CartStatus.failure, errorMessage: e.toString()),
      );
    }
  }

  void increaseCart(Cart cart) async {
    try {
      await _increaseQuantityUseCase(cart);
      getCartList();
    } catch (e) {
      emit(
        state.copyWith(status: CartStatus.failure, errorMessage: e.toString()),
      );
    }
  }

  void decreaseCart(Cart cart) async {
    try {
      await _decreaseQuantityUseCase(cart);
      getCartList();
    } catch (e) {
      emit(
        state.copyWith(status: CartStatus.failure, errorMessage: e.toString()),
      );
    }
  }

  void calculateTotalPrice() {
    try {
      if (tempCartList.isEmpty) {
        emit(state.copyWith(status: CartStatus.success, totalPrice: 0));
      } else {
        double tempPrice = 0;
        for (final cart in tempCartList) {
          tempPrice += cart.price * cart.quantity;
        }
        emit(state.copyWith(status: CartStatus.success, totalPrice: tempPrice));
      }
    } catch (e) {
      emit(
        state.copyWith(status: CartStatus.failure, errorMessage: e.toString()),
      );
    }
  }
}
