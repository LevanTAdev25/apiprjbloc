import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:testapiprj/cart/data/datasources/cart_local_datasource.dart';
import 'package:testapiprj/cart/data/models/cart_model.dart';
import 'package:testapiprj/cart/data/repositories/cart_repository_impl.dart';
import 'package:testapiprj/cart/domain/repositories/cart_repository.dart';
import 'package:testapiprj/cart/domain/usecases/add_to_cart_usecase.dart';
import 'package:testapiprj/cart/domain/usecases/decrease_quantity_usecase.dart';
import 'package:testapiprj/cart/domain/usecases/get_cart_list_usecase.dart';
import 'package:testapiprj/cart/domain/usecases/increase_quantity_usecase.dart';
import 'package:testapiprj/cart/domain/usecases/remove_from_cart_usecase.dart';
import 'package:testapiprj/cart/presentation/bloc/cart_cubit.dart';

Future<void> initCartDependencies(GetIt sl) async {
  final Box<CartModel> cartBox = await Hive.openBox<CartModel>("cart");
  sl.registerSingleton<Box<CartModel>>(cartBox);
  sl.registerLazySingleton<CartLocalDatasource>(
    () => CartLocalDatasourceImpl(sl<Box<CartModel>>()),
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
  sl.registerLazySingleton<IncreaseQuantityUseCase>(
    () => IncreaseQuantityUseCase(sl<CartRepository>()),
  );
  sl.registerLazySingleton<DecreaseQuantityUseCase>(
    () => DecreaseQuantityUseCase(sl<CartRepository>()),
  );
  sl.registerFactory<CartCubit>(
    () => CartCubit(
      sl<AddToCartUseCase>(),
      sl<GetCartListUseCase>(),
      sl<RemoveFromCartUseCase>(),
      sl<IncreaseQuantityUseCase>(),
      sl<DecreaseQuantityUseCase>(),
    ),
  );
}
