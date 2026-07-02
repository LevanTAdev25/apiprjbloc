import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testapiprj/base/base_usecase.dart';
import 'package:testapiprj/base/params/get_products_param.dart';
import 'package:testapiprj/category/domain/entities/category.dart';

import 'package:testapiprj/exception/unauthorized_exception.dart';
import 'package:testapiprj/product/data/dto/create_production_dto.dart';
import 'package:testapiprj/product/data/dto/update_production_dto.dart';
import 'package:testapiprj/product/domain/entities/product.dart';
import 'package:testapiprj/product/domain/usecases/add_product_usecase.dart';
import 'package:testapiprj/product/domain/usecases/get_category_usecase.dart';
import 'package:testapiprj/product/domain/usecases/get_product_usecase.dart';
import 'package:testapiprj/product/domain/usecases/remove_product_usecase.dart';
import 'package:testapiprj/product/domain/usecases/update_product_usecase.dart';
import 'package:testapiprj/product/presentation/bloc/product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  final AddProductUseCase _addProductUseCase;
  final GetProductUseCase _getProductUseCase;
  final UpdateProductUseCase _updateProductUseCase;
  final RemoveProductUseCase _removeProductUseCase;
  final GetCategoryUseCase _getCategoryUseCase;
  final nameProductController = TextEditingController();
  final codeProductController = TextEditingController();
  final priceProductController = TextEditingController();
  final stockProductController = TextEditingController();
  final descriptionProductController = TextEditingController();
  final imageProductController = TextEditingController();
  final scrollController = ScrollController();
  List<Category> categories = [];
  Category? selectedCategory;
  int? selectedCategoryId;
  List<Product> _products = [];
  int _page = 1;
  final int _limit = 10;
  bool _isLoadingMore = false;
  bool _hasMore = true;
  int? currentId;
  Product? intentProductData;
  ProductCubit({
    required this._addProductUseCase,
    required this._getProductUseCase,
    required this._updateProductUseCase,
    required this._removeProductUseCase,
    required this._getCategoryUseCase,
  }) : super(ProductInitial()) {
    scrollController.addListener(_onScroll);
  }

  @override
  Future<void> close() {
    nameProductController.dispose();
    codeProductController.dispose();
    priceProductController.dispose();
    stockProductController.dispose();
    descriptionProductController.dispose();
    imageProductController.dispose();
    scrollController.dispose();
    return super.close();
  }

  void _onScroll() {
    if (scrollController.position.pixels >=
        scrollController.position.maxScrollExtent - 200) {
      loadMoreProducts();
    }
  }

  void changeCategory(Category? value) {
    selectedCategory = value;
    if (state is ProductSuccess) {
      final current = state as ProductSuccess;
      emit(current.copyWith(selectedCategory: value));
    }
  }

  void changeFormCategory(Category? category) {
    selectedCategory = category;
    emit(ProductFormChanged());
  }

  void updateDataController(Product product) {
    currentId = product.id;
    nameProductController.text = product.name;
    codeProductController.text = product.code;
    priceProductController.text = product.price.toString();
    stockProductController.text = product.stock.toString();
    descriptionProductController.text = product.description;
    imageProductController.text = product.image;
  }

  void clearController() {
    nameProductController.text = "";
    codeProductController.text = "";
    priceProductController.text = "";
    stockProductController.text = "";
    descriptionProductController.text = "";
    imageProductController.text = "";
  }

  void loadCategoriesList() async {
    emit(ProductLoading());
    try {
      categories = await _getCategoryUseCase(const NoParams());
      emit(ProductCategorySuccess());
    } on UnauthorizedException {
      emit(ProductUnauthorized());
    } catch (e) {
      emit(ProductFailed(e.toString()));
    }
  }

  void loadProductLists({int? selectedCategoryId}) async {
    emit(ProductLoading());
    try {
      _page = 1;
      _hasMore = true;
      final productsList = await _getProductUseCase(
        GetProductParams(page: _page, limit: _limit),
      );
      if (productsList.isEmpty) {
        emit(ProductEmpty(selectedCategory: selectedCategory));
        return;
      }
      _products = productsList;
      if (selectedCategoryId != null) {
        _products = _products.where((e) {
          return e.category.id == selectedCategoryId;
        }).toList();
        if (_products.isEmpty) {
          emit(ProductEmpty(selectedCategory: selectedCategory));
          return;
        }
      }
      if (productsList.length < _limit) {
        _hasMore = false;
      }
      emit(ProductSuccess(_products, selectedCategory: selectedCategory));
    } on UnauthorizedException {
      emit(ProductUnauthorized());
    } catch (e) {
      emit(ProductFailed(e.toString()));
    }
  }

  void loadMoreProducts() async {
    if (_isLoadingMore || !_hasMore) return;
    _isLoadingMore = true;
    try {
      _page++;
      final productsList = await _getProductUseCase(
        GetProductParams(page: _page, limit: _limit),
      );
      if (productsList.isEmpty) {
        _hasMore = false;
      } else {
        _products.addAll(productsList);
        if (productsList.length < _limit) {
          _hasMore = false;
        }
        emit(
          ProductSuccess(
            List.from(_products),
            selectedCategory: selectedCategory,
          ),
        );
      }
    } on UnauthorizedException {
      emit(ProductUnauthorized());
    } catch (e) {
      emit(ProductFailed(e.toString()));
    } finally {
      _isLoadingMore = false;
    }
  }

  void addProduct(CreateProductionDto product) async {
    emit(ProductAddLoading());
    try {
      await _addProductUseCase(product);
      emit(ProductAddSuccess());
    } on UnauthorizedException {
      emit(ProductUnauthorized());
    } catch (e) {
      emit(ProductAddFailed(e.toString()));
    }
  }

  void removeProduct(int id) async {
    emit(ProductLoading());
    try {
      await _removeProductUseCase(id);
      emit(ProductRemoveSuccess());
    } on UnauthorizedException {
      emit(ProductUnauthorized());
    } catch (e) {
      emit(ProductRemoveFailed(e.toString()));
    }
  }

  void updateProduct(UpdateProductionDto product) async {
    emit(ProductUpdateLoading());
    try {
      await _updateProductUseCase(product);
      emit(ProductUpdateSuccess());
    } on UnauthorizedException {
      emit(ProductUnauthorized());
    } catch (e) {
      emit(ProductUpdateFailed(e.toString()));
    }
  }
}
