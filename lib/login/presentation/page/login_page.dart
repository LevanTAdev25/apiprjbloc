import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testapiprj/cart/presentation/bloc/cart_cubit.dart';
import 'package:testapiprj/category/presentation/bloc/category_cubit.dart';
import 'package:testapiprj/dependencies/get_it_config.dart';
import 'package:testapiprj/login/presentation/bloc/login_cubit.dart';
import 'package:testapiprj/login/presentation/bloc/login_state.dart';
import 'package:testapiprj/navigation/bottom_tab_bar/bloc/bottom_tab_bar_cubit.dart';
import 'package:testapiprj/navigation/home/home.dart';
import 'package:testapiprj/product/presentation/bloc/product_cubit.dart';

class FormLogin extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text("Tai khoan"),
        TextFormField(
          validator: (value) {
            if (value == null || value.isEmpty) {
              return "Tài khoản không được để trống";
            }
            return null;
          },
          autovalidateMode: AutovalidateMode.onUserInteraction,
          controller: context.read<LoginCubit>().usernameController,
          decoration: InputDecoration(
            contentPadding: EdgeInsets.all(10),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(10)),
            ),
          ),
        ),
        SizedBox(height: 10),
        const Text("Mat khau"),
        TextFormField(
          validator: (value) {
            if (value == null || value.isEmpty) {
              return "Mật khẩu không được để trống";
            }
            return null;
          },
          autovalidateMode: AutovalidateMode.onUserInteraction,
          obscureText: true,
          controller: context.read<LoginCubit>().passwordController,
          decoration: InputDecoration(
            contentPadding: EdgeInsets.all(10),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(10)),
            ),
          ),
        ),
        ElevatedButton(
          onPressed: () {
            context.read<LoginCubit>().loginToMainApp(
              username: context.read<LoginCubit>().usernameController.text,
              password: context.read<LoginCubit>().passwordController.text,
            );
          },
          child: const Text("Dang nhap"),
        ),
      ],
    );
  }
}

class SignOut extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return const Center(child: const Text("Hello"));
  }
}

class LoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(title: const Text("Login form")),
      body: Column(
        children: [
          Expanded(
            child: BlocConsumer<LoginCubit, LoginState>(
              listener: (context, state) {
                if (state.status == LoginStatus.success ||
                    state.status == LoginStatus.isLoggedIn) {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                      builder: (context) => MultiBlocProvider(
                        providers: [
                          BlocProvider<BottomTabBarCubit>(
                            create: (context) => sl<BottomTabBarCubit>(),
                          ),
                          BlocProvider.value(value: context.read<LoginCubit>()),
                        ],
                        child: HomeScreen(),
                      ),
                    ),
                  );
                }

                if (state.status == LoginStatus.failure) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(state.errorMessage)));
                }
              },
              builder: (context, state) {
                if (state.status == LoginStatus.loading) {
                  return const Center(child: CircularProgressIndicator());
                }
                return FormLogin();
              },
            ),
          ),
        ],
      ),
    );
  }
}
