import 'package:dio/dio.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:testapiprj/api/config.dart';
import 'package:testapiprj/login/data/models/auth_model.dart';
import 'package:testapiprj/login/domain/entities/token.dart';

abstract class LoginRemoteDatasource {
  Future<Token> login({required String username, required String password});
}

class LoginRemoteDatasourceImpl implements LoginRemoteDatasource {
  @override
  Future<TokenModel> login({
    required String username,
    required String password,
  }) async {
    try {
      var response = await DataApi().dio.post(
        "/login",
        data: {'username': username, 'password': password},
      );
      print(response.data);

      return TokenModel(
        token: response.data['data']['access_token'],
        status: response.statusCode ?? 200,
      );
    } on DioException catch (e) {
      if (e.response != null) {
        print("$e");
        final serverMessage =
            e.response?.data['message'] ?? 'Đăng nhập thất bại';
        return TokenModel(
          token: serverMessage,
          status: e.response!.statusCode ?? 400,
        );
      }
      return TokenModel(
        token: 'Không thể kết nối tới máy chủ. Vui lòng kiểm tra mạng!',
        status: 500,
      );
    } catch (e) {
      print("Unknown Error: $e");
      return TokenModel(
        token: 'Đã xảy ra lỗi hệ thống không xác định!',
        status: 500,
      );
    }
  }

  @override
  Future<void> putToken(String token) {
    // TODO: implement putToken
    throw UnimplementedError();
  }
}
