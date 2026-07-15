import 'package:testapiprj/cart/data/datasources/cart_local_datasource.dart';
import 'package:testapiprj/cart/data/models/cart_model.dart';
import 'package:testapiprj/cart/domain/entities/cart.dart';
import 'package:testapiprj/cart/domain/repositories/cart_repository.dart';

class CartRepositoryImpl extends CartRepository {
  CartLocalDatasource _cartLocalDatasource;
  CartRepositoryImpl(this._cartLocalDatasource);
  @override
  Future<void> addToCart(Cart cart) async {
    CartModel cartModel = CartModel(
      id: cart.id,
      name: cart.name,
      price: cart.price,
      category: cart.category,
      image: cart.image,
      quantity: cart.quantity,
      stock: cart.stock,
    );
    await _cartLocalDatasource.addToCart(cartModel);
  }

  @override
  List<Cart> getCartList() {
    final listCartModel = _cartLocalDatasource.getCartList();
    List<Cart> listCart = listCartModel
        .map(
          (cartModel) => Cart(
            id: cartModel.id,
            name: cartModel.name,
            price: cartModel.price,
            category: cartModel.category,
            image: cartModel.image,
            quantity: cartModel.quantity,
            stock: cartModel.stock,
          ),
        )
        .toList();
    return listCart;
  }

  @override
  Future<void> removeFromCart(int id) async {
    // TODO: implement removeFromCart
    await _cartLocalDatasource.removeFromCart(id);
  }

  @override
  Future<void> decreaseQuantity(Cart cart) async {
    final CartModel cartModel = CartModel.mapToCartModel(cart);
    await _cartLocalDatasource.decreaseQuantity(cartModel);
  }

  @override
  Future<void> increaseQuantity(Cart cart) async {
    final CartModel cartModel = CartModel.mapToCartModel(cart);
    await _cartLocalDatasource.increaseQuantity(cartModel);
  }
}
