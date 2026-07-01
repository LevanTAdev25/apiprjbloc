import 'package:hive_flutter/hive_flutter.dart';
part 'category.g.dart';

@HiveType(typeId: 1)
class Category {
  @HiveField(0)
  int id;
  @HiveField(1)
  int status;
  @HiveField(2)
  DateTime createAt;
  @HiveField(3)
  DateTime updateAt;
  @HiveField(4)
  String name;
  Category({
    required this.id,
    required this.status,
    required this.createAt,
    required this.updateAt,
    required this.name,
  });
  static Category fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'],
      status: json['status'],
      createAt: DateTime.parse(json['created_at']),
      updateAt: DateTime.parse(json['updated_at']),
      name: json['name'],
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Category && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
