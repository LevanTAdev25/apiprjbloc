import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testapiprj/cart/presentation/bloc/cart_cubit.dart';
import 'package:testapiprj/cart/presentation/bloc/cart_state.dart';

class CartPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(title: const Text("Danh sách giỏ hàng")),
      body: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          if (state is Cartloading) {
            return const CircularProgressIndicator();
          } else if (state is CartSuccess) {
            if (state.cartList.isEmpty) {
              return Center(
                child: const Text("Không có sản phẩm nào trong giỏ hàng"),
              );
            }
            final carts = state.cartList;
            return ListView.builder(
              itemCount: carts.length,
              itemBuilder: (context, index) {
                return Card(
                  elevation: 4,
                  shadowColor: Colors.blueGrey,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(2)),
                    side: BorderSide(color: Colors.pink),
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Image.network(
                        carts[index].image,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Icon(Icons.laptop);
                        },
                      ),
                    ),
                    title: Text(carts[index].name),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(Icons.delete),
                          onPressed: () {
                            context.read<CartCubit>().removeFromCart(
                              carts[index].id,
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }
          return const Text("Danh sách trống");
        },
      ),
    );
  }
}
