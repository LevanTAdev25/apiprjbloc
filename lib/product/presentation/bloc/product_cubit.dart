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
  final addFormKey = GlobalKey<FormState>();
  final updateFormKey = GlobalKey<FormState>();
  List<Category> categories = [];
  Category? selectedCategory;
  int? selectedCategoryId;
  int? _filterCategoryId;
  List<Product> _products = [];
  int _page = 1;
  final int _limit = 10;
  bool _isLoadingMore = false;
  bool _hasMore = true;
  int? currentId;
  Product? intentProductData;
  ProductCubit(
    this._addProductUseCase,
    this._getProductUseCase,
    this._updateProductUseCase,
    this._removeProductUseCase,
    this._getCategoryUseCase,
  ) : super(ProductState(status: ProductStatus.initial)) {
    initLoadList();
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
    scrollController.removeListener(_onScroll);
    scrollController.dispose();
    return super.close();
  }

  Future<void> initLoadList() async {
    await loadProductLists();
    await loadCategoriesList();
  }

  void _onScroll() {
    if (scrollController.position.pixels >=
        scrollController.position.maxScrollExtent - 200) {
      loadMoreProducts();
    }
  }

  void changeCategory(Category? value) {
    selectedCategory = value;
    if (state.status == ProductStatus.success) {
      final current = state;
      emit(current.copyWith(selectedCategory: value));
    }
  }

  void changeFormCategory(Category? category) {
    selectedCategory = category;
    emit(state.copyWith(status: ProductStatus.formChanged));
  }

  void updateDataController(Product product) {
    currentId = product.id;
    selectedCategory = product.category;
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

  Future<void> loadCategoriesList() async {
    emit(state.copyWith(status: ProductStatus.loading));
    try {
      categories = await _getCategoryUseCase(const NoParams());
      emit(state.copyWith(status: ProductStatus.success));
    } on UnauthorizedException {
      emit(state.copyWith(status: ProductStatus.unauthorized));
    } catch (e) {
      emit(
        state.copyWith(
          status: ProductStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> loadProductLists({int? selectedCategoryId}) async {
    emit(state.copyWith(status: ProductStatus.loading));
    // Lưu lại category đang lọc để dùng khi load thêm trang
    _filterCategoryId = selectedCategoryId;
    try {
      _page = 1;
      _hasMore = true;
      final productsList = await _getProductUseCase(
        GetProductParams(
          page: _page,
          limit: _limit,
          categoryId: _filterCategoryId,
        ),
      );
      _products = productsList;
      if (productsList.length < _limit) {
        _hasMore = false;
      }
      emit(
        state.copyWith(
          status: ProductStatus.success,
          productList: List.from(_products),
          selectedCategory: selectedCategory,
        ),
      );
    } on UnauthorizedException {
      emit(state.copyWith(status: ProductStatus.unauthorized));
    } catch (e) {
      emit(
        state.copyWith(
          status: ProductStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  void loadMoreProducts() async {
    if (_isLoadingMore || !_hasMore) return;
    _isLoadingMore = true;
    try {
      _page++;
      final productsList = await _getProductUseCase(
        GetProductParams(
          page: _page,
          limit: _limit,
          categoryId: _filterCategoryId,
        ),
      );
      if (productsList.isEmpty) {
        _hasMore = false;
      } else {
        _products.addAll(productsList);
        if (productsList.length < _limit) {
          _hasMore = false;
        }
        emit(
          state.copyWith(
            productList: List.from(_products),
            selectedCategory: selectedCategory,
          ),
        );
      }
    } on UnauthorizedException {
      emit(state.copyWith(status: ProductStatus.unauthorized));
    } catch (e) {
      emit(
        state.copyWith(
          status: ProductStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    } finally {
      _isLoadingMore = false;
    }
  }

  Future<void> addProduct(CreateProductionDto product) async {
    emit(state.copyWith(status: ProductStatus.loading));
    try {
      await _addProductUseCase(product);
      emit(state.copyWith(status: ProductStatus.success));
    } on UnauthorizedException {
      emit(state.copyWith(status: ProductStatus.unauthorized));
    } catch (e) {
      emit(
        state.copyWith(
          status: ProductStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  void removeProduct(int id) async {
    emit(state.copyWith(status: ProductStatus.loading));
    try {
      await _removeProductUseCase(id);
      await loadProductLists();
    } on UnauthorizedException {
      emit(state.copyWith(status: ProductStatus.unauthorized));
    } catch (e) {
      emit(
        state.copyWith(
          status: ProductStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> updateProduct(UpdateProductionDto product) async {
    emit(state.copyWith(status: ProductStatus.loading));
    try {
      await _updateProductUseCase(product);
      emit(state.copyWith(status: ProductStatus.success));
    } on UnauthorizedException {
      emit(state.copyWith(status: ProductStatus.unauthorized));
    } catch (e) {
      emit(
        state.copyWith(
          status: ProductStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
