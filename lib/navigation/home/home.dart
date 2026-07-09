import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testapiprj/cart/presentation/bloc/cart_cubit.dart';
import 'package:testapiprj/category/presentation/bloc/category_cubit.dart';
import 'package:testapiprj/dependencies/get_it_config.dart';

import 'package:testapiprj/login/presentation/page/logout_page.dart';
import 'package:testapiprj/navigation/bottom_tab_bar/bloc/bottom_tab_bar_cubit.dart';
import 'package:testapiprj/product/presentation/bloc/product_cubit.dart';
import 'package:testapiprj/product/presentation/pages/product_list_page.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  final pages = [ProductListPage(), LogoutPage()];
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<CartCubit>(
          create: (context) => sl<CartCubit>()..getCartList(),
        ),
        BlocProvider<ProductCubit>(
          create: (context) =>
              sl<ProductCubit>()..loadProductLists()..loadCategoriesList(),
        ),
        BlocProvider<CategoryCubit>(
          create: (context) => sl<CategoryCubit>()..loadCategoriesList(),
        ),
      ],
      child: BlocBuilder<BottomTabBarCubit, int>(
        builder: (context, state) {
          return Scaffold(
            body: IndexedStack(index: state, children: pages),
            bottomNavigationBar: NavigationBar(
              selectedIndex: state,
              onDestinationSelected: (index) {
                context.read<BottomTabBarCubit>().changeIndex(index);
              },
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.production_quantity_limits),
                  label: "Sản phẩm",
                ),
                NavigationDestination(
                  icon: Icon(Icons.person),
                  label: "Đăng xuất",
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
