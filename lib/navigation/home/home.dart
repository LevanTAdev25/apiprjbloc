import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:testapiprj/login/presentation/page/logout_page.dart';
import 'package:testapiprj/navigation/bottom_tab_bar/bloc/bottom_tab_bar_cubit.dart';
import 'package:testapiprj/product/presentation/pages/product_list_page.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  final pages = [ProductListPage(), LogoutPage()];
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return BlocBuilder<BottomTabBarCubit, int>(
      builder: (context, state) {
        return Scaffold(
          body: IndexedStack(index: state, children: pages),
          bottomNavigationBar: NavigationBar(
            selectedIndex: state,
            onDestinationSelected: (index) {
              context.read<BottomTabBarCubit>().changeIndex(index);
            },
            destinations: [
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
    );
  }
}
