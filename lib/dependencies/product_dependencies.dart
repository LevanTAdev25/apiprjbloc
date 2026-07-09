import 'package:get_it/get_it.dart';
import 'package:testapiprj/product/data/datasources/product_remote_datasource.dart';
import 'package:testapiprj/product/data/repositories/product_repository_impl.dart';
import 'package:testapiprj/product/domain/repositories/product_repository.dart';
import 'package:testapiprj/product/domain/usecases/add_product_usecase.dart';
import 'package:testapiprj/product/domain/usecases/get_category_usecase.dart';
import 'package:testapiprj/product/domain/usecases/get_product_usecase.dart';
import 'package:testapiprj/product/domain/usecases/remove_product_usecase.dart';
import 'package:testapiprj/product/domain/usecases/update_product_usecase.dart';
import 'package:testapiprj/product/presentation/bloc/product_cubit.dart';

void initProductDependencies(GetIt sl) {
  sl.registerLazySingleton<ProductRemoteDatasource>(
    () => ProductRemoteDatasourceImpl(),
  );
  sl.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(sl<ProductRemoteDatasource>()),
  );
  sl.registerLazySingleton<AddProductUseCase>(
    () => AddProductUseCase(sl<ProductRepository>()),
  );
  sl.registerLazySingleton<GetProductUseCase>(
    () => GetProductUseCase(sl<ProductRepository>()),
  );
  sl.registerLazySingleton<UpdateProductUseCase>(
    () => UpdateProductUseCase(sl<ProductRepository>()),
  );
  sl.registerLazySingleton<RemoveProductUseCase>(
    () => RemoveProductUseCase(sl<ProductRepository>()),
  );
  sl.registerLazySingleton<GetCategoryUseCase>(
    () => GetCategoryUseCase(sl<ProductRepository>()),
  );
  sl.registerFactory<ProductCubit>(
    () => ProductCubit(
      addProductUseCase: sl<AddProductUseCase>(),
      getProductUseCase: sl<GetProductUseCase>(),
      updateProductUseCase: sl<UpdateProductUseCase>(),
      removeProductUseCase: sl<RemoveProductUseCase>(),
      getCategoryUseCase: sl<GetCategoryUseCase>(),
    ),
  );
}
