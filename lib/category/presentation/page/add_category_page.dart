import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testapiprj/category/domain/entities/category.dart';
import 'package:testapiprj/category/presentation/bloc/category_cubit.dart';
import 'package:testapiprj/category/presentation/bloc/category_state.dart';
import 'package:testapiprj/login/presentation/page/login_page.dart';
import 'package:testapiprj/login/presentation/bloc/login_cubit.dart';

class AddCategoryPage extends StatelessWidget {
  AddCategoryPage({super.key});
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context, true);
          },
        ),
        title: const Text("Thêm danh mục"),
      ),
      body: BlocListener<CategoryCubit, CategoryState>(
        listener: (context, state) {
          if (state is CategoryAddSuccess) {
            Navigator.pop(context, true);
          }
          if (state is CategoryUnauthorized) {
            context.read<LoginCubit>().logout();
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => LoginPage()),
              (_) => false,
            );
          }
          if (state is CategoryFailedState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message ?? "Đã xảy ra lỗi")),
            );
          }
        },
        child: BlocBuilder<CategoryCubit, CategoryState>(
          builder: (context, state) {
            final isLoading = state is CategoryLoading;
            final isEditable = !isLoading;

            return SafeArea(
              child: Column(
                children: [
                  TextFormField(
                    controller: context
                        .read<CategoryCubit>()
                        .currentNameController,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Tên danh mục không được để trống";
                      }
                      return null;
                    },
                    enabled: isEditable,
                    decoration: InputDecoration(
                      errorText: (state is CategoryFormState)
                          ? state.errorText
                          : null,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      ),
                    ),
                  ),
                  Flexible(
                    child: ElevatedButton(
                      onPressed: isLoading
                          ? null
                          : () {
                              if (context.read<CategoryCubit>().isValidData(
                                context
                                    .read<CategoryCubit>()
                                    .currentNameController
                                    .text,
                              )) {
                                context.read<CategoryCubit>().addNewCategory(
                                  Category(
                                    id: 999,
                                    name: context
                                        .read<CategoryCubit>()
                                        .currentNameController
                                        .text,
                                    status: 1,
                                    createAt: DateTime.now(),
                                    updateAt: DateTime.now(),
                                  ),
                                );
                              }
                            },
                      child: isLoading
                          ? CircularProgressIndicator()
                          : const Text("Thêm danh mục"),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
