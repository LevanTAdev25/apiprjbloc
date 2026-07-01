import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:testapiprj/category/presentation/bloc/category_cubit.dart';
import 'package:testapiprj/category/presentation/bloc/category_state.dart';
import 'package:testapiprj/category/presentation/page/add_category_page.dart';
import 'package:testapiprj/login/presentation/bloc/login_cubit.dart';
import 'package:testapiprj/login/presentation/page/login_page.dart';

import 'package:testapiprj/product/presentation/bloc/product_cubit.dart';

class CategoryListPage extends StatelessWidget {
  CategoryListPage({super.key});
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(title: Text("Danh sách danh mục")),
      body: BlocListener<CategoryCubit, CategoryState>(
        listener: (context, state) {
          if (state is CategoryUnauthorized) {
            context.read<LoginCubit>().logout();
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => LoginPage()),
              (_) => false,
            );
          }
        },
        child: BlocConsumer<CategoryCubit, CategoryState>(
          listener: (context, state) {
            if (state is CategoryRemoveSuccess) {
              context.read<CategoryCubit>().loadCategoriesList();
            }
          },
          builder: (context, state) {
            if (state is CategoryLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is CategorySuccess) {
              final categories = state.listCategory;
              context.read<ProductCubit>().categories = categories;
              return ListView.builder(
                padding: EdgeInsets.only(bottom: 80),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(categories[index].name),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // IconButton(
                        //   onPressed: () {
                        //     context.read<CategoryCubit>().removeCurrentCategory(
                        //       categories[index].id,
                        //     );
                        //   },
                        //   icon: Icon(Icons.edit),
                        // ),
                        IconButton(
                          onPressed: () {
                            context.read<CategoryCubit>().removeCurrentCategory(
                              categories[index].id,
                            );
                          },
                          icon: Icon(Icons.delete),
                        ),
                      ],
                    ),
                  );
                },
              );
            }
            return const Center(child: Text("Danh mục trống"));
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: "addCategory",
        child: Icon(Icons.add),
        onPressed: () async {
          context.read<CategoryCubit>().initValid();
          context.read<CategoryCubit>().currentNameController.clear();
          final changed = await Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (context) => AddCategoryPage()));
          if (!context.mounted) return;
          if (changed == true) {
            context.read<CategoryCubit>().loadCategoriesList();
          }
        },
      ),
    );
  }
}
