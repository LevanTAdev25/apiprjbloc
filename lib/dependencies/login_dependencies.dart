import 'package:get_it/get_it.dart';
import 'package:testapiprj/login/data/datasources/login_remote_datasource.dart';
import 'package:testapiprj/login/data/repositories/login_repository_imp.dart';
import 'package:testapiprj/login/domain/repositories/login_repository.dart';
import 'package:testapiprj/login/domain/usecases/login_usecase.dart';
import 'package:testapiprj/login/presentation/bloc/login_cubit.dart';

void initLoginDependencies(GetIt sl) {
  sl.registerLazySingleton<LoginRemoteDatasource>(
    () => LoginRemoteDatasourceImpl(),
  );
  sl.registerLazySingleton<LoginRepository>(
    () => LoginRepositoryImpl(sl<LoginRemoteDatasource>()),
  );
  sl.registerLazySingleton<LoginUseCase>(
    () => LoginUseCase(sl<LoginRepository>()),
  );
  sl.registerFactory(() => LoginCubit(loginUseCase: sl<LoginUseCase>()));
}
