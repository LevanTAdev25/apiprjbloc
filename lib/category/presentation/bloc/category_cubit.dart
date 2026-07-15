import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testapiprj/category/data/datasources/category_local_datasource.dart';
import 'package:testapiprj/category/domain/entities/category.dart';
import 'package:testapiprj/category/domain/usecases/add_category_usecase.dart';
import 'package:testapiprj/category/domain/usecases/get_category_usecase.dart';

import 'package:testapiprj/category/domain/usecases/remove_category_usecase.dart';
import 'package:testapiprj/category/domain/usecases/update_category_usecase.dart';
import 'package:testapiprj/category/presentation/bloc/category_state.dart';
import 'package:testapiprj/exception/unauthorized_exception.dart';

class CategoryCubit extends Cubit<CategoryState> {
  final AddCategoryUseCase _addCategoryUseCase;
  final GetCategoryUsecase _getCategoryUsecase;
  final RemoveCategoryUseCase _removeCategoryUseCase;
  final UpdateCategoryUseCase _updateCategoryUseCase;
  final TextEditingController currentNameController = TextEditingController();
  CategoryCubit({
    required this._addCategoryUseCase,
    required this._getCategoryUsecase,
    required this._removeCategoryUseCase,
    required this._updateCategoryUseCase,
  }) : super(CategoryInitial()) {
    loadCategoriesList();
  }
  bool isValidData(String? value) {
    final CategoryFormState formState;
    if (state is CategoryFormState) {
      formState = state as CategoryFormState;
    } else {
      formState = CategoryFormState(nameCategory: null, errorText: null);
    }

    if (value == null || value.isEmpty) {
      emit(formState.copyForm(null, "Trường dữ liệu không được để trống"));
      return false;
    }
    emit(formState.copyForm(value, null));
    return true;
  }

  @override
  Future<void> close() {
    currentNameController.dispose();
    return super.close();
  }

  void initValid() {
    emit(CategoryFormState(nameCategory: null, errorText: null));
  }

  Future<List<Category>> getCategoriesList() async {
    final List<Category> categoryNames = [];
    final categories = await _getCategoryUsecase();
    for (final category in categories) {
      categoryNames.add(category);
    }
    return categoryNames;
  }

  void loadCategoriesList() async {
    emit(CategoryLoading());
    try {
      final categories = await _getCategoryUsecase();
      emit(CategorySuccess(categories));
    } on UnauthorizedException {
      emit(CategoryUnauthorized());
    } catch (e) {
      emit(CategoryFailedState(e.toString()));
    }
  }

  void addNewCategory(Category category) async {
    emit(CategoryLoading());
    try {
      await _addCategoryUseCase(category);
      emit(CategoryAddSuccess());
    } on UnauthorizedException {
      print("BAT DUOC 401");
      emit(CategoryUnauthorized());
    } catch (e) {
      final msg = e.toString().replaceAll("Exception: ", "");
      emit(CategoryFailedState(msg));
    }
  }

  void removeCurrentCategory(int id) async {
    try {
      await _removeCategoryUseCase(id);
      emit(CategoryRemoveSuccess());
    } on UnauthorizedException {
      emit(CategoryUnauthorized());
    } catch (e) {
      final msg = e.toString().replaceAll("Exception: ", "");
      emit(CategoryFailedState(msg));
    }
  }

  void showSnackBarFailed(BuildContext context) {
    if (state is CategoryFailedState) {
      ScaffoldMessenger.of(context)
        ..removeCurrentSnackBar()
        ..showSnackBar(
          SnackBar(content: Text((state as CategoryFailedState).message!)),
        );
    }
  }
}
