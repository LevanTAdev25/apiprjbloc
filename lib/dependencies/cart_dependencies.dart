import 'package:get_it/get_it.dart';
import 'package:testapiprj/cart/data/datasources/cart_local_datasource.dart';
import 'package:testapiprj/cart/data/repositories/cart_repository_impl.dart';
import 'package:testapiprj/cart/domain/repositories/cart_repository.dart';
import 'package:testapiprj/cart/domain/usecases/add_to_cart_usecase.dart';
import 'package:testapiprj/cart/domain/usecases/get_cart_list_usecase.dart';
import 'package:testapiprj/cart/domain/usecases/remove_from_cart_usecase.dart';
import 'package:testapiprj/cart/presentation/bloc/cart_cubit.dart';

void initCartDependencies(GetIt sl) {
  sl.registerLazySingleton<CartLocalDatasource>(
    () => CartLocalDatasourceImpl(),
  );
  sl.registerLazySingleton<CartRepository>(
    () => CartRepositoryImpl(sl<CartLocalDatasource>()),
  );
  sl.registerLazySingleton<AddToCartUseCase>(
    () => AddToCartUseCase(sl<CartRepository>()),
  );
  sl.registerLazySingleton<GetCartListUseCase>(
    () => GetCartListUseCase(sl<CartRepository>()),
  );
  sl.registerLazySingleton<RemoveFromCartUseCase>(
    () => RemoveFromCartUseCase(sl<CartRepository>()),
  );
  sl.registerFactory<CartCubit>(
    () => CartCubit(
      addToCartUseCase: sl<AddToCartUseCase>(),
      getCartListUseCase: sl<GetCartListUseCase>(),
      removeFromCartUseCase: sl<RemoveFromCartUseCase>(),
    ),
  );
}
