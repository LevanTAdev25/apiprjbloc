import 'package:testapiprj/login/domain/entities/auth.dart';
import 'package:testapiprj/login/domain/repositories/login_repository.dart';

class LoginUseCase {
  final LoginRepository _loginrepository;
  LoginUseCase(this._loginrepository);
  Future<Token> login({
    required String username,
    required String password,
  }) async {
    return await _loginrepository.login(username: username, password: password);
  }
}
