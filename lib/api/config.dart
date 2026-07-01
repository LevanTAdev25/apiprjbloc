import 'package:dio/dio.dart';
import 'package:testapiprj/network/auth_interceptor.dart';

class DataApi {
  final Dio dio;
  static final DataApi _instance = DataApi._internal();
  DataApi._internal()
    : dio = Dio(
        BaseOptions(
          baseUrl: "http://10.0.2.2:1997/api/v1",
          connectTimeout: Duration(seconds: 5),
          receiveTimeout: (Duration(seconds: 5)),
        ),
      ) {
    dio.interceptors.add(AuthInterceptor());
  }
  factory DataApi() {
    return _instance;
  }
}
