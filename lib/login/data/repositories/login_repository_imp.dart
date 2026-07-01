import 'package:testapiprj/login/data/datasources/login_remote_datasource.dart';
import 'package:testapiprj/login/domain/entities/auth.dart';
import 'package:testapiprj/login/domain/repositories/login_repository.dart';

class LoginRepositoryImpl extends LoginRepository {
  final LoginRemoteDatasource _loginRemoteDatasource;
  LoginRepositoryImpl(this._loginRemoteDatasource);
  @override
  Future<Token> login({
    required String username,
    required String password,
  }) async {
    // TODO: implement login
    return await _loginRemoteDatasource.login(
      username: username,
      password: password,
    );
  }
}
