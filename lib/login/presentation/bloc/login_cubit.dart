import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testapiprj/base/base_usecase.dart';
import 'package:testapiprj/login/data/datasources/login_local_datasource.dart';
import 'package:testapiprj/login/domain/usecases/check_login_usecase.dart';

import 'package:testapiprj/login/domain/usecases/login_usecase.dart';
import 'package:testapiprj/login/domain/usecases/logout_usecase.dart';
import 'package:testapiprj/login/presentation/bloc/login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginUseCase _loginUseCase;
  final CheckLoginUseCase _checkLoginUseCase;
  final LogoutUseCase _logoutUseCase;
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  LoginCubit(this._loginUseCase, this._checkLoginUseCase, this._logoutUseCase)
    : super(LoginState(status: LoginStatus.initial));
  @override
  Future<void> close() {
    usernameController.dispose();
    passwordController.dispose();
    return super.close();
  }

  void isLoggedIn() async {
    final checkLoggedIn = await _checkLoginUseCase(const NoParams());
    if (checkLoggedIn != null) {
      emit(state.copyWith(status: LoginStatus.isLoggedIn));
    }
  }

  void logout() async {
    emit(state.copyWith(status: LoginStatus.initial));
    await _logoutUseCase(const NoParams());
  }

  Future<void> loginToMainApp({
    required String username,
    required String password,
  }) async {
    emit(state.copyWith(status: LoginStatus.loading));
    try {
      final response = await _loginUseCase(
        username: username,
        password: password,
      );
      if (response.status == 200) {
        if (response.token.isNotEmpty) {
          emit(state.copyWith(status: LoginStatus.success));
        } else {
          emit(
            state.copyWith(
              status: LoginStatus.failure,
              errorMessage:
                  "Tài khoản hoặc mật khẩu không chính xác (Token rỗng)",
            ),
          );
        }
      } else {
        emit(
          state.copyWith(
            status: LoginStatus.failure,
            errorMessage: response.token.isNotEmpty
                ? response.token
                : "Đăng nhập thất bại. Vui lòng thử lại!",
          ),
        );
      }
    } catch (e) {
      print("LỖI TẠI CUBIT: $e");
      emit(
        state.copyWith(
          status: LoginStatus.failure,
          errorMessage:
              "Đăng nhập thất bại. Vui lòng kiểm tra lại kết nối hoặc thông tin!",
        ),
      );
    }
  }
}
