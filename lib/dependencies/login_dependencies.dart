import 'package:get_it/get_it.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:testapiprj/login/data/datasources/login_local_datasource.dart';
import 'package:testapiprj/login/data/datasources/login_remote_datasource.dart';
import 'package:testapiprj/login/data/repositories/login_repository_imp.dart';
import 'package:testapiprj/login/domain/entities/token.dart';
import 'package:testapiprj/login/domain/repositories/login_repository.dart';
import 'package:testapiprj/login/domain/usecases/check_login_usecase.dart';
import 'package:testapiprj/login/domain/usecases/login_usecase.dart';
import 'package:testapiprj/login/domain/usecases/logout_usecase.dart';
import 'package:testapiprj/login/presentation/bloc/login_cubit.dart';

Future<void> initLoginDependencies(GetIt sl) async {
  final Box<Token> authBox = await Hive.openBox<Token>("session");
  sl.registerSingleton<Box<Token>>(authBox);
  sl.registerLazySingleton<LoginLocalDatasource>(
    () => LoginLocalDatasourceImpl(sl<Box<Token>>()),
  );
  sl.registerLazySingleton<LoginRemoteDatasource>(
    () => LoginRemoteDatasourceImpl(),
  );
  sl.registerLazySingleton<LoginRepository>(
    () => LoginRepositoryImpl(
      sl<LoginRemoteDatasource>(),
      sl<LoginLocalDatasource>(),
    ),
  );
  sl.registerLazySingleton<LoginUseCase>(
    () => LoginUseCase(sl<LoginRepository>()),
  );
  sl.registerLazySingleton<CheckLoginUseCase>(
    () => CheckLoginUseCase(sl<LoginRepository>()),
  );
  sl.registerLazySingleton<LogoutUseCase>(
    () => LogoutUseCase(sl<LoginRepository>()),
  );
  sl.registerFactory(
    () => LoginCubit(
      loginUseCase: sl<LoginUseCase>(),
      checkLoginUseCase: sl<CheckLoginUseCase>(),
      logoutUseCase: sl<LogoutUseCase>(),
    ),
  );
}
