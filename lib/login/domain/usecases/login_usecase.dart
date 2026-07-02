import 'package:testapiprj/login/domain/entities/token.dart';
import 'package:testapiprj/login/domain/repositories/login_repository.dart';

class LoginUseCase {
  final LoginRepository _loginRepository;
  LoginUseCase(this._loginRepository);
  Future<Token> call({
    required String username,
    required String password,
  }) async {
    return await _loginRepository.login(username: username, password: password);
  }
}
