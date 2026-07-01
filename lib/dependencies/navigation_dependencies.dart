import 'package:get_it/get_it.dart';
import 'package:testapiprj/navigation/bottom_tab_bar/bloc/bottom_tab_bar_cubit.dart';

void initNavigationDependencies(GetIt sl) {
  sl.registerFactory<BottomTabBarCubit>(() => BottomTabBarCubit());
}
