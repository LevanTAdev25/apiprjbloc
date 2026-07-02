import 'package:testapiprj/login/domain/entities/token.dart';

abstract class LoginRepository {
  Future<Token> login({required String username, required String password});
  Future<Token?> checkLogin();
  Future<void> logout();
}
