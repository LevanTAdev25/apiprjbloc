import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testapiprj/product/presentation/bloc/product_cubit.dart';

class DetailProductPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    final intentProduct = context.read<ProductCubit>().intentProductData;
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: EdgeInsets.all(5),
          child: CircleAvatar(
            child: Image.network(
              intentProduct!.image,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Icon(Icons.laptop);
              },
            ),
          ),
        ),
        title: Text(intentProduct.name),
      ),
      body: Column(
        children: [
          Text("Code: ${intentProduct.code}"),
          SizedBox(height: 8),
          Text("Price: ${intentProduct.price}"),
          SizedBox(height: 8),
          Text("Stock: ${intentProduct.stock}"),
          SizedBox(height: 8),
          Text("Category: ${intentProduct.category.name}"),
          SizedBox(height: 8),
          Text("Description: ${intentProduct.description}"),
          SizedBox(height: 8),
          Image.network(
            intentProduct.image,
            fit: BoxFit.scaleDown,
            errorBuilder: (context, error, stacktrace) {
              return Image.network(
                "https://hunggiaco.com/wp-content/uploads/2026/06/tom-meme-1.jpg",
              );
            },
          ),
        ],
      ),
    );
  }
}
