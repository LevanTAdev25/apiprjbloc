import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:testapiprj/cart/data/models/cart_model.dart';

import 'package:testapiprj/cart/presentation/bloc/cart_cubit.dart';
import 'package:testapiprj/cart/presentation/bloc/cart_state.dart';
import 'package:testapiprj/cart/presentation/pages/cart_page.dart';

import 'package:testapiprj/category/domain/entities/category.dart';
import 'package:testapiprj/category/presentation/bloc/category_cubit.dart';
import 'package:testapiprj/login/presentation/bloc/login_cubit.dart';
import 'package:testapiprj/login/presentation/page/login_page.dart';
import 'package:testapiprj/product/presentation/bloc/product_cubit.dart';
import 'package:testapiprj/product/presentation/bloc/product_state.dart';
import 'package:testapiprj/product/presentation/pages/add_product_page.dart';
import 'package:testapiprj/product/presentation/pages/detail_product_page.dart';
import 'package:testapiprj/product/presentation/pages/update_product_page.dart';

class ProductListPage extends StatelessWidget {
  ProductListPage({super.key});
  @override
  Widget build(BuildContext context) {
    // TODO: implement build

    return Scaffold(
      appBar: AppBar(
        title: Text("Danh sach san pham"),
        actions: [
          BlocBuilder<CartCubit, CartState>(
            builder: ((context, state) {
              if (state is CartSuccess) {
                return Badge(
                  label: Text("${state.totalQuantity}"),
                  isLabelVisible: true,
                  child: IconButton(
                    onPressed: () {
                      final cartCubit = context.read<CartCubit>();
                      cartCubit.getCartList();
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => BlocProvider.value(
                            value: cartCubit,
                            child: CartPage(),
                          ),
                        ),
                      );
                    },
                    icon: Icon(Icons.shopping_cart),
                  ),
                );
              }
              return Text("Dang tai du lieu");
            }),
          ),
        ],
      ),
      body: Column(
        children: [
          BlocBuilder<ProductCubit, ProductState>(
            buildWhen: (previous, current) =>
                current is ProductLoading ||
                current is ProductSuccess ||
                current is ProductEmpty ||
                current is ProductFailed ||
                current is ProductCategorySuccess,
            builder: (context, state) {
              final categories = context.read<ProductCubit>().categories;
              return Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<Category?>(
                    value: state is ProductSuccess
                        ? state.selectedCategory
                        : state is ProductEmpty
                        ? state.selectedCategory
                        : null,
                    isExpanded: true,
                    items: [
                      const DropdownMenuItem<Category?>(
                        value: null,
                        child: Text("Tất cả"),
                      ),
                      ...categories.map((location) {
                        return DropdownMenuItem<Category?>(
                          value: location,
                          child: Text(location.name),
                        );
                      }),
                    ],
                    onChanged: (value) {
                      context.read<ProductCubit>().changeCategory(value);
                      if (value == null) {
                        context.read<ProductCubit>().loadProductLists();
                      } else {
                        context.read<ProductCubit>().loadProductLists(
                          selectedCategoryId: value.id,
                        );
                      }
                    },
                  ),
                ),
              );
            },
          ),
          Expanded(
            child: BlocListener<ProductCubit, ProductState>(
              listener: (context, state) {
                if (state is ProductUnauthorized) {
                  context.read<LoginCubit>().logout();
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => LoginPage()),
                    (_) => false,
                  );
                }
                if (state is ProductRemoveSuccess) {
                  context.read<ProductCubit>().loadProductLists();
                }
                if (state is ProductRemoveFailed) {
                  ScaffoldMessenger.of(context)
                    ..removeCurrentSnackBar()
                    ..showSnackBar((SnackBar(content: Text(state.message))));
                }
              },
              child: BlocBuilder<ProductCubit, ProductState>(
                buildWhen: (previous, current) =>
                    current is ProductLoading ||
                    current is ProductSuccess ||
                    current is ProductFailed ||
                    current is ProductEmpty ||
                    current is ProductInitial,
                builder: (context, state) {
                  if (state is ProductLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is ProductEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.inbox_outlined,
                            size: 64,
                            color: Colors.grey,
                          ),
                          SizedBox(height: 12),
                          Text(
                            "Không có sản phẩm nào",
                            style: TextStyle(fontSize: 16, color: Colors.grey),
                          ),
                        ],
                      ),
                    );
                  } else if (state is ProductSuccess) {
                    final products = state.productList;
                    return RefreshIndicator(
                      onRefresh: () async {
                        return context.read<ProductCubit>().loadProductLists();
                      },
                      child: ListView.builder(
                        controller: context
                            .read<ProductCubit>()
                            .scrollController,
                        padding: EdgeInsets.only(bottom: 80),
                        itemCount: products.length,
                        itemBuilder: (context, index) {
                          return Card(
                            elevation: 4,
                            shadowColor: Colors.grey.withOpacity(0.5),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.all(
                                Radius.circular(10),
                              ),
                              side: BorderSide(color: Colors.blue),
                            ),
                            child: ListTile(
                              leading: CircleAvatar(
                                child: Image.network(
                                  products[index].image,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Icon(Icons.laptop);
                                  },
                                ),
                              ),
                              title: Text(products[index].name),

                              onTap: () {
                                final productCubit = context
                                    .read<ProductCubit>();
                                productCubit.intentProductData =
                                    products[index];
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => BlocProvider.value(
                                      value: productCubit,
                                      child: DetailProductPage(),
                                    ),
                                  ),
                                );
                              },
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: Icon(Icons.edit),
                                    onPressed: () {
                                      final productCubit = context
                                          .read<ProductCubit>();
                                      productCubit.updateDataController(
                                        products[index],
                                      );
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              BlocProvider.value(
                                                value: productCubit,
                                                child: UpdateProductPage(),
                                              ),
                                        ),
                                      );
                                    },
                                  ),
                                  IconButton(
                                    icon: Icon(Icons.delete),
                                    onPressed: () {
                                      context
                                          .read<ProductCubit>()
                                          .removeProduct(products[index].id);
                                    },
                                  ),
                                  IconButton(
                                    icon: Icon(Icons.add_shopping_cart),
                                    onPressed: () {
                                      context.read<CartCubit>().addToCart(
                                        CartModel(
                                          id: products[index].id,
                                          name: products[index].name,
                                          price: products[index].price,
                                          category: products[index].category,
                                          image: products[index].image,
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  } else if (state is ProductFailed) {
                    return Center(child: Text(state.message!));
                  }
                  return const Center(child: Text("Không có sản phẩm nào"));
                },
              ),
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        heroTag: "addProduct",
        onPressed: () {
          final productCubit = context.read<ProductCubit>();
          productCubit.clearController();
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => BlocProvider.value(
                value: productCubit,
                child: AddProductPage(),
              ),
            ),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
