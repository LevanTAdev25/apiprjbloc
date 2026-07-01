class UpdateProductionDto {
  int id;
  String name;
  String code;
  double price;
  int stock;
  int categoryId;
  String description;
  String image;
  UpdateProductionDto({
    required this.id,
    required this.name,
    required this.code,
    required this.price,
    required this.stock,
    required this.categoryId,
    required this.description,
    required this.image,
  });
  static Map<String, dynamic> toJson(UpdateProductionDto productDto) {
    return {
      'name': productDto.name,
      'code': productDto.code,
      'price': productDto.price,
      'stock': productDto.stock,
      'category_id': productDto.categoryId,
      'description': productDto.description,
      'image': productDto.image,
    };
  }
}
