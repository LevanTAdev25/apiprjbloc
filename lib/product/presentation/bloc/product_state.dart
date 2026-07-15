import 'package:testapiprj/category/domain/entities/category.dart';
import 'package:testapiprj/product/domain/entities/product.dart';

enum ProductStatus {
  initial,
  loading,
  success,
  failure,
  unauthorized,
  empty,
  formChanged,
}

const _sentinel = Object();

class ProductState {
  final ProductStatus status;
  final List<Product>? productList;
  final Category? selectedCategory;
  final String errorMessage;
  ProductState({
    required this.status,
    this.productList,
    this.selectedCategory,
    this.errorMessage = "",
  });
  ProductState copyWith({
    ProductStatus? status,
    List<Product>? productList,
    Object? selectedCategory = _sentinel,
    String? errorMessage,
  }) {
    return ProductState(
      status: status ?? this.status,
      productList: productList ?? this.productList,
      selectedCategory: selectedCategory == _sentinel
          ? this.selectedCategory
          : selectedCategory as Category?,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
