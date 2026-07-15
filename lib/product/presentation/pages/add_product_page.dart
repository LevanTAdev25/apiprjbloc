import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testapiprj/category/domain/entities/category.dart';

import 'package:testapiprj/product/data/dto/create_production_dto.dart';

import 'package:testapiprj/product/presentation/bloc/product_cubit.dart';
import 'package:testapiprj/product/presentation/bloc/product_state.dart';

class AddProductPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Them san pham")),
      body: SingleChildScrollView(
        child: BlocListener<ProductCubit, ProductState>(
          listener: (context, state) {
            if (state.status == ProductStatus.success) {
              ScaffoldMessenger.of(context)
                ..removeCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(content: Text("Thêm sản phẩm thành công")),
                );
              context.read<ProductCubit>().loadProductLists();
              Navigator.pop(context);
            }
            if (state.status == ProductStatus.failure) {
              ScaffoldMessenger.of(context)
                ..removeCurrentSnackBar()
                ..showSnackBar(SnackBar(content: Text(state.errorMessage)));
            }
          },
          child: BlocBuilder<ProductCubit, ProductState>(
            buildWhen: (previous, current) =>
                current.status == ProductStatus.loading ||
                current.status == ProductStatus.success ||
                current.status == ProductStatus.failure ||
                current.status == ProductStatus.formChanged,

            builder: (context, state) {
              final isLoading = state.status == ProductStatus.loading;
              final isEditable = !isLoading;
              return Form(
                key: context.read<ProductCubit>().addFormKey,
                child: Padding(
                  padding: EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Tên sản phẩm"),
                      TextFormField(
                        enabled: isEditable,
                        controller: context
                            .read<ProductCubit>()
                            .nameProductController,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Tên sản phẩm không được dể trống";
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                          ),
                        ),
                      ),
                      SizedBox(height: 8),
                      const Text("Code"),
                      TextFormField(
                        enabled: isEditable,
                        controller: context
                            .read<ProductCubit>()
                            .codeProductController,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Mã code không được để trống";
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                          ),
                        ),
                      ),
                      SizedBox(height: 8),
                      const Text("Giá sản phẩm"),
                      TextFormField(
                        enabled: isEditable,
                        controller: context
                            .read<ProductCubit>()
                            .priceProductController,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Mã code không được để trống";
                          }
                          if (double.tryParse(value) == null) {
                            return "Giá tiền phải đúng định dạng";
                          }
                          if (double.tryParse(value) != null &&
                              double.parse(value) < 0) {
                            return "Giá tiền phải lớn hơn 0";
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                          ),
                        ),
                      ),
                      SizedBox(height: 8),
                      const Text("Số lượng tồn kho"),
                      TextFormField(
                        enabled: isEditable,
                        controller: context
                            .read<ProductCubit>()
                            .stockProductController,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Số lượng tồn kho không được để trống";
                          }
                          if (int.tryParse(value) == null) {
                            return "Nhập đúng định dạng số lượng tồn kho";
                          }
                          if (int.tryParse(value) != null &&
                              int.parse(value) < 0) {
                            return "Số lượng tồn kho không được bé hơn 0";
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                          ),
                        ),
                      ),
                      SizedBox(height: 8),
                      const Text("Nhập mô tả"),
                      TextFormField(
                        enabled: isEditable,
                        controller: context
                            .read<ProductCubit>()
                            .descriptionProductController,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Mô tả không được để trống";
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                          ),
                        ),
                      ),
                      SizedBox(height: 8),
                      const Text("Nhập link ảnh"),
                      TextFormField(
                        enabled: isEditable,
                        controller: context
                            .read<ProductCubit>()
                            .imageProductController,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Link ảnh không được để trống";
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                          ),
                        ),
                      ),
                      SizedBox(height: 8),
                      (() {
                        final categories = context
                            .read<ProductCubit>()
                            .categories;
                        if (categories.isNotEmpty &&
                            context.read<ProductCubit>().selectedCategory ==
                                null) {
                          context.read<ProductCubit>().changeFormCategory(
                            categories.first,
                          );
                        }
                        return DropdownButtonHideUnderline(
                          child: DropdownButton<Category>(
                            value:
                                context.read<ProductCubit>().selectedCategory ??
                                (categories.isNotEmpty
                                    ? categories.first
                                    : null),
                            items: categories.map((location) {
                              return DropdownMenuItem<Category>(
                                value: location,
                                child: Text(location.name),
                              );
                            }).toList(),
                            onChanged: (value) {
                              context.read<ProductCubit>().changeFormCategory(
                                value!,
                              );
                            },
                          ),
                        );
                      })(),
                      SizedBox(height: 8),

                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 50),
                        ),
                        onPressed: isLoading
                            ? null
                            : () async {
                                if (context
                                    .read<ProductCubit>()
                                    .addFormKey
                                    .currentState!
                                    .validate()) {
                                  final product = CreateProductionDto(
                                    id: 999,
                                    name: context
                                        .read<ProductCubit>()
                                        .nameProductController
                                        .text,
                                    code: context
                                        .read<ProductCubit>()
                                        .codeProductController
                                        .text,
                                    price: double.parse(
                                      context
                                          .read<ProductCubit>()
                                          .priceProductController
                                          .text,
                                    ),
                                    stock: int.parse(
                                      context
                                          .read<ProductCubit>()
                                          .stockProductController
                                          .text,
                                    ),
                                    categoryId: context
                                        .read<ProductCubit>()
                                        .selectedCategory!
                                        .id,

                                    description: context
                                        .read<ProductCubit>()
                                        .descriptionProductController
                                        .text,
                                    image: context
                                        .read<ProductCubit>()
                                        .imageProductController
                                        .text,
                                  );
                                  await context.read<ProductCubit>().addProduct(
                                    product,
                                  );
                                  context
                                      .read<ProductCubit>()
                                      .changeFormCategory(null);
                                }
                              },
                        child: const Text("Them san pham"),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
