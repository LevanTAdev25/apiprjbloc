import 'package:testapiprj/category/domain/entities/category.dart';
import 'package:testapiprj/product/domain/entities/product.dart';

sealed class ProductState {}

class ProductInitial extends ProductState {}

class ProductLoading extends ProductState {}

class ProductSuccess extends ProductState {
  final List<Product> productList;
  final Category? selectedCategory;

  ProductSuccess(this.productList, {this.selectedCategory});
  ProductSuccess copyWith({
    List<Product>? productList,
    Object? selectedCategory = _noValue,
  }) {
    return ProductSuccess(
      productList ?? this.productList,
      selectedCategory: selectedCategory == _noValue
          ? this.selectedCategory
          : selectedCategory as Category?,
    );
  }
}

const _noValue = Object();

class ProductEmpty extends ProductState {
  final Category? selectedCategory;
  ProductEmpty({this.selectedCategory});
}

class ProductFormChanged extends ProductState {}

class ProductAddLoading extends ProductState {}

class ProductAddSuccess extends ProductState {}

class ProductAddFailed extends ProductState {
  final String message;
  ProductAddFailed(this.message);
}

class ProductRemoveLoading extends ProductState {}

class ProductRemoveSuccess extends ProductState {}

class ProductRemoveFailed extends ProductState {
  final String message;
  ProductRemoveFailed(this.message);
}

class ProductUpdateLoading extends ProductState {}

class ProductUpdateSuccess extends ProductState {}

class ProductUpdateFailed extends ProductState {
  final String message;
  ProductUpdateFailed(this.message);
}

class ProductUnauthorized extends ProductState {}

class ProductFailed extends ProductState {
  final String? message;
  ProductFailed(this.message);
}

class ProductCategorySuccess extends ProductState {}
