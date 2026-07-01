import 'package:testapiprj/category/domain/entities/category.dart';

class CategoryModel extends Category {
  CategoryModel({
    required super.id,
    required super.name,
    required super.createAt,
    required super.updateAt,
    required super.status,
  });
  static CategoryModel fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'],
      status: json['status'],
      createAt: DateTime.parse(json['created_at']),
      updateAt: DateTime.parse(json['updated_at']),
      name: json['name'],
    );
  }
}
