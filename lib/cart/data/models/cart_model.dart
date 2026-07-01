import 'package:hive_flutter/hive_flutter.dart';
import 'package:testapiprj/cart/domain/entities/cart.dart';
import 'package:testapiprj/category/domain/entities/category.dart';
part 'cart_model.g.dart';

@HiveType(typeId: 2)
class CartModel extends Cart {
  @HiveField(0)
  @override
  final int id;
  @HiveField(1)
  @override
  final String name;
  @HiveField(2)
  @override
  final double price;
  @HiveField(3)
  @override
  final Category category;
  @HiveField(4)
  @override
  final String image;
  CartModel({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    required this.image,
  }) : super(
         id: id,
         category: category,
         name: name,
         price: price,
         image: image,
       );
}
