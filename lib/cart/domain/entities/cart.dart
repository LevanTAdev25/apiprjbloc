import 'package:testapiprj/category/domain/entities/category.dart';

class Cart {
  final int id;

  final String name;

  final double price;

  final Category category;
  final String image;
  final int quantity;
  final int stock;

  Cart({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    required this.image,
    required this.quantity,
    required this.stock,
  });
}
