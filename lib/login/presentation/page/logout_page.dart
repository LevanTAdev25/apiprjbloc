import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testapiprj/login/presentation/bloc/login_cubit.dart';
import 'package:testapiprj/login/presentation/bloc/login_state.dart';
import 'package:testapiprj/login/presentation/page/login_page.dart';

class LogoutPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Thông tin cá nhân")),
      body: BlocListener<LoginCubit, LoginState>(
        listener: (context, state) {
          if (state.status == LoginStatus.initial) {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => LoginPage()),
              (_) => false,
            );
          }
        },
        child: BlocBuilder<LoginCubit, LoginState>(
          builder: (context, state) {
            return Center(
              child: Column(
                children: [
                  CircleAvatar(child: Icon(Icons.person)),
                  Container(
                    height: 50,
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        context.read<LoginCubit>().logout();
                      },
                      child: const Text("Đăng xuất"),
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
