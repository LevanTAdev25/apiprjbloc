import 'package:testapiprj/category/domain/entities/category.dart';

class Product {
  int id;
  String name;
  String code;
  double price;
  int stock;
  Category category;
  String description;
  String image;
  Product({
    required this.id,
    required this.name,
    required this.code,
    required this.price,
    required this.stock,
    required this.category,

    required this.description,
    required this.image,
  });
}
