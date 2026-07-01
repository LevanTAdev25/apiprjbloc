import 'package:testapiprj/login/domain/entities/auth.dart';

abstract class LoginRepository {
  Future<Token> login({required String username, required String password});
}
