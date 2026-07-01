import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testapiprj/login/data/datasources/login_local_datasource.dart';

import 'package:testapiprj/login/domain/usecases/login_usecase.dart';
import 'package:testapiprj/login/presentation/bloc/login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginUseCase _loginUseCase;
  LoginCubit({required this._loginUseCase}) : super(LoginInitial());
  void isLoggedIn() async {
    final checkLoggedIn = await authBox.get("access_token");
    if (checkLoggedIn != null) {
      emit(IsLoggedIn());
    }
  }

  void logout() async {
    await authBox.delete('access_token');
    emit(LoginInitial());
  }

  Future<void> loginToMainApp({
    required String username,
    required String password,
  }) async {
    emit(LoginLoading());
    try {
      final response = await _loginUseCase.login(
        username: username,
        password: password,
      );
      if (response.status == 200) {
        print(response.status);
        if (response.token.isNotEmpty) {
          print(response.token);
          authBox.put("access_token", response);
          emit(LoginSuccess(response.token));
        } else {
          emit(
            LoginFailed("Tài khoản hoặc mật khẩu không chính xác (Token rỗng)"),
          );
        }
      } else {
        emit(
          LoginFailed(
            response.token.isNotEmpty
                ? response.token
                : "Đăng nhập thất bại. Vui lòng thử lại!",
          ),
        );
      }
    } catch (e) {
      print("LỖI TẠI CUBIT: $e");
      emit(
        LoginFailed(
          "Đăng nhập thất bại. Vui lòng kiểm tra lại kết nối hoặc thông tin!",
        ),
      );
    }
  }
}
