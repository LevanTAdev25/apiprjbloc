import 'package:hive_flutter/hive_flutter.dart';
import 'package:testapiprj/cart/domain/entities/cart.dart';
import 'package:testapiprj/category/domain/entities/category.dart';
part 'cart_model.g.dart';

@HiveType(typeId: 2)
class CartModel {
  @HiveField(0)
  final int id;
  @HiveField(1)
  final String name;
  @HiveField(2)
  final double price;
  @HiveField(3)
  final Category category;
  @HiveField(4)
  final String image;
  @HiveField(5)
  final int quantity;
  @HiveField(6)
  final int stock;
  CartModel({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    required this.image,
    required this.quantity,
    required this.stock,
  });
  static CartModel mapToCartModel(Cart cart) {
    return CartModel(
      id: cart.id,
      name: cart.name,
      price: cart.price,
      category: cart.category,
      image: cart.image,
      quantity: cart.quantity,
      stock: cart.stock,
    );
  }

  CartModel copyWith({
    int? id,
    String? name,
    double? price,
    Category? category,
    String? image,
    int? quantity,
    int? stock,
  }) {
    return CartModel(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      category: category ?? this.category,
      image: image ?? this.image,
      quantity: quantity ?? this.quantity,
      stock: stock ?? this.stock,
    );
  }
}
