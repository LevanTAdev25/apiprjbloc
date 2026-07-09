import 'package:get_it/get_it.dart';
import 'package:testapiprj/dependencies/cart_dependencies.dart';
import 'package:testapiprj/dependencies/login_dependencies.dart';
import 'package:testapiprj/dependencies/navigation_dependencies.dart';
import 'package:testapiprj/dependencies/category_dependencies.dart';
import 'package:testapiprj/dependencies/product_dependencies.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  await initLoginDependencies(sl);
  initCategoryDependencies(sl);
  initProductDependencies(sl);
  await initCartDependencies(sl);
  initNavigationDependencies(sl);
}
