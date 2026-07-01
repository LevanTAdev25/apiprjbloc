import 'package:dio/dio.dart';
import 'package:testapiprj/login/data/datasources/login_local_datasource.dart';
import 'package:testapiprj/login/domain/entities/auth.dart';

class AuthInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // TODO: implement onRequest
    final Token? token = authBox.get('access_token');

    if (token != null && token.token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer ${token.token}';
    }

    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // TODO: implement onError
    if (err.response?.statusCode == 401) {
      authBox.delete('access_token');
    }
    handler.next(err);
  }
}
