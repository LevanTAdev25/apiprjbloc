import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testapiprj/cart/domain/entities/cart.dart';
import 'package:testapiprj/cart/presentation/bloc/cart_cubit.dart';
import 'package:testapiprj/cart/presentation/bloc/cart_state.dart';
import 'package:testapiprj/cart/presentation/pages/cart_page.dart';
import 'package:testapiprj/category/domain/entities/category.dart';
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
              return Badge(
                label: Text("${state.totalQuantity}"),
                isLabelVisible: true,
                child: IconButton(
                  onPressed: () {
                    final cartCubit = context.read<CartCubit>();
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
            }),
          ),
        ],
      ),
      body: Column(
        children: [
          BlocBuilder<ProductCubit, ProductState>(
            buildWhen: (previous, current) =>
                current.status == ProductStatus.loading ||
                current.status == ProductStatus.success ||
                current.status == ProductStatus.failure ||
                current.status == ProductStatus.formChanged,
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
                    value: state.status == ProductStatus.success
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
                if (state.status == ProductStatus.unauthorized) {
                  context.read<LoginCubit>().logout();
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => LoginPage()),
                    (_) => false,
                  );
                }

                if (state.status == ProductStatus.failure) {
                  ScaffoldMessenger.of(context)
                    ..removeCurrentSnackBar()
                    ..showSnackBar(
                      (SnackBar(content: Text(state.errorMessage))),
                    );
                }
              },
              child: BlocBuilder<ProductCubit, ProductState>(
                buildWhen: (previous, current) =>
                    current.status == ProductStatus.loading ||
                    current.status == ProductStatus.success ||
                    current.status == ProductStatus.failure,
                builder: (context, state) {
                  if (state.status == ProductStatus.loading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state.status == ProductStatus.empty) {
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
                  } else if (state.status == ProductStatus.success) {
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
                        itemCount: products!.length,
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
                                        Cart(
                                          id: products[index].id,
                                          name: products[index].name,
                                          price: products[index].price,
                                          category: products[index].category,
                                          image: products[index].image,
                                          stock: products[index].stock,
                                          quantity: 1,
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
                  } else if (state.status == ProductStatus.failure) {
                    return Center(child: Text(state.errorMessage));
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
