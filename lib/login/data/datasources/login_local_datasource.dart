import 'package:hive_flutter/hive_flutter.dart';
import 'package:testapiprj/login/domain/entities/token.dart';

abstract class LoginLocalDatasource {
  Future<void> putToken(Token token);
  Future<Token?> getToken();
  Future<void> deleteToken();
}

class LoginLocalDatasourceImpl implements LoginLocalDatasource {
  final Box _authBox;
  LoginLocalDatasourceImpl(this._authBox);
  @override
  Future<void> deleteToken() async {
    await _authBox.delete("access_token");
  }

  @override
  Future<Token?> getToken() async {
    final checkLoggedIn = _authBox.get("access_token");
    if (checkLoggedIn == null) return null;
    return checkLoggedIn as Token;
  }

  @override
  Future<void> putToken(Token token) async {
    try {
      await _authBox.put("access_token", token);
    } catch (e) {
      throw Exception("Không thể lưu");
    }
  }
}
