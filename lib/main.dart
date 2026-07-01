import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:testapiprj/cart/data/datasources/cart_local_datasource.dart';
import 'package:testapiprj/cart/data/models/cart_model.dart';
import 'package:testapiprj/cart/domain/entities/cart.dart';
import 'package:testapiprj/cart/presentation/bloc/cart_cubit.dart';
import 'package:testapiprj/category/data/datasources/category_local_datasource.dart';
import 'package:testapiprj/category/domain/entities/category.dart';

import 'package:testapiprj/category/presentation/bloc/category_cubit.dart';
import 'package:testapiprj/dependencies/get_it_config.dart';
import 'package:testapiprj/login/data/datasources/login_local_datasource.dart';
import 'package:testapiprj/login/domain/entities/auth.dart';

import 'package:testapiprj/login/presentation/bloc/login_cubit.dart';
import 'package:testapiprj/login/presentation/page/login_page.dart';
import 'package:testapiprj/navigation/bottom_tab_bar/bloc/bottom_tab_bar_cubit.dart';
import 'package:testapiprj/product/presentation/bloc/product_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(TokenAdapter());
  Hive.registerAdapter(CategoryAdapter());
  Hive.registerAdapter(CartModelAdapter());
  categoryBox = await Hive.openBox<Category>('categories');
  authBox = await Hive.openBox<Token>("session");
  cartBox = await Hive.openBox<CartModel>("cart");
  await initDependencies();
  runApp(const MyApp());
}

class TestApi extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build

    return Container(child: Center(child: Text("Hello world")));
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => sl<CartCubit>()..getCartList()),
        BlocProvider(create: (context) => sl<BottomTabBarCubit>()),
        BlocProvider(create: (context) => sl<ProductCubit>()),
        BlocProvider<LoginCubit>(
          create: (context) => sl<LoginCubit>()..isLoggedIn(),
        ),
        BlocProvider<CategoryCubit>(create: (context) => sl<CategoryCubit>()),
      ],
      child: MaterialApp(
        home: Scaffold(
          body: LoginPage(),
          floatingActionButton: FloatingActionButton(onPressed: () {}),
        ),
      ),
    );
  }
}
