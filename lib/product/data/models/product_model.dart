import 'package:testapiprj/category/data/models/category_model.dart';
import 'package:testapiprj/product/domain/entities/product.dart';

class ProductModel extends Product {
  ProductModel({
    required super.id,
    required super.name,
    required super.code,
    required super.price,
    required super.stock,
    required super.category,
    required super.description,
    required super.image,
  });
  static ProductModel fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      name: json['name'],
      code: json['code'],
      price: (json['price'] as num).toDouble(),
      stock: json['stock'],
      category: CategoryModel(
        id: json['category']['id'],
        name: json['category']['name'],
        createAt: DateTime.parse(json['category']['created_at']),
        updateAt: DateTime.parse(json['category']['updated_at']),
        status: json['category']['status'],
      ),
      description: json['description'],
      image: json['image'],
    );
  }
}
