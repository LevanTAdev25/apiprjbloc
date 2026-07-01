import 'package:testapiprj/category/domain/entities/category.dart';

sealed class CategoryState {}

class CategoryInitial extends CategoryState {}

class CategoryLoading extends CategoryState {}

class CategorySuccess extends CategoryState {
  final List<Category> listCategory;
  CategorySuccess(this.listCategory);
}

class CategoryFailedState extends CategoryState {
  String? message;
  CategoryFailedState(this.message);
}

class CategoryUnauthorized extends CategoryState {}

class CategoryAddSuccess extends CategoryState {}

class CategoryRemoveSuccess extends CategoryState {}

class CategoryFormState extends CategoryState {
  final String? nameCategory;
  final String? errorText;

  CategoryFormState({this.nameCategory, this.errorText});
  CategoryFormState copyForm(String? newCategory, String? errorText) {
    return CategoryFormState(
      nameCategory: newCategory ?? "Unknown",
      errorText: errorText,
    );
  }
}
