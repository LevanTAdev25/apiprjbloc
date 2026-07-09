import 'package:dio/dio.dart';
import 'package:testapiprj/dependencies/get_it_config.dart';
import 'package:testapiprj/login/data/datasources/login_local_datasource.dart';
import 'package:testapiprj/login/domain/entities/token.dart';

class AuthInterceptor extends Interceptor {
  final LoginLocalDatasource _loginLocalDatasource = sl<LoginLocalDatasource>();
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final Token? token = await _loginLocalDatasource.getToken();

    if (token != null && token.token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer ${token.token}';
    }

    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    // TODO: implement onError
    if (err.response?.statusCode == 401) {
      await _loginLocalDatasource.deleteToken();
    }
    handler.next(err);
  }
}
