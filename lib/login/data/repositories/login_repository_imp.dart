import 'package:testapiprj/login/data/datasources/login_local_datasource.dart';
import 'package:testapiprj/login/data/datasources/login_remote_datasource.dart';
import 'package:testapiprj/login/domain/entities/token.dart';
import 'package:testapiprj/login/domain/repositories/login_repository.dart';

class LoginRepositoryImpl extends LoginRepository {
  final LoginLocalDatasource _loginLocalDatasource;
  final LoginRemoteDatasource _loginRemoteDatasource;
  LoginRepositoryImpl(this._loginRemoteDatasource, this._loginLocalDatasource);
  @override
  Future<Token> login({
    required String username,
    required String password,
  }) async {
    final token = await _loginRemoteDatasource.login(
      username: username,
      password: password,
    );
    if (token.status == 200) {
      _loginLocalDatasource.putToken(token);
    }
    return token;
  }

  @override
  Future<Token?> checkLogin() async {
    return await _loginLocalDatasource.getToken();
  }

  @override
  Future<void> logout() async {
    // TODO: implement logout
    await _loginLocalDatasource.deleteToken();
  }
}
