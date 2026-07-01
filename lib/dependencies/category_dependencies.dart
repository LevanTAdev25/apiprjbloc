import 'package:get_it/get_it.dart';
import 'package:testapiprj/category/data/datasources/category_remote_datasource.dart';
import 'package:testapiprj/category/data/repositories/category_repository_imp.dart';
import 'package:testapiprj/category/domain/repositories/category_repository.dart';
import 'package:testapiprj/category/domain/usecases/add_category_usecase.dart';
import 'package:testapiprj/category/domain/usecases/get_category_usecase.dart';

import 'package:testapiprj/category/domain/usecases/remove_category_usecase.dart';
import 'package:testapiprj/category/domain/usecases/update_category_usecase.dart';
import 'package:testapiprj/category/presentation/bloc/category_cubit.dart';

void initCategoryDependencies(GetIt sl) {
  sl.registerLazySingleton<CategoryRemoteDatasource>(
    () => CategoryRemoteDatasourceImpl(),
  );
  sl.registerLazySingleton<CategoryRepository>(
    () => CategoryRepositoryImpl(sl<CategoryRemoteDatasource>()),
  );
  sl.registerLazySingleton<AddCategoryUseCase>(
    () => AddCategoryUseCase(sl<CategoryRepository>()),
  );

  sl.registerLazySingleton<UpdateCategoryUseCase>(
    () => UpdateCategoryUseCase(sl<CategoryRepository>()),
  );
  sl.registerLazySingleton<RemoveCategoryUseCase>(
    () => RemoveCategoryUseCase(sl<CategoryRepository>()),
  );
  sl.registerLazySingleton<GetCategoryUsecase>(
    () => GetCategoryUsecase(sl<CategoryRepository>()),
  );
  sl.registerFactory<CategoryCubit>(
    () => CategoryCubit(
      addCategoryUseCase: sl<AddCategoryUseCase>(),
      getCategoryUsecase: sl<GetCategoryUsecase>(),
      removeCategoryUseCase: sl<RemoveCategoryUseCase>(),
      updateCategoryUseCase: sl<UpdateCategoryUseCase>(),
    ),
  );
}
