import 'package:testapiprj/base/base_usecase.dart';
import 'package:testapiprj/login/domain/entities/token.dart';
import 'package:testapiprj/login/domain/repositories/login_repository.dart';
import 'package:testapiprj/product/domain/repositories/product_repository.dart';

class CheckLoginUseCase extends BaseUseCase<Token?, NoParams> {
  LoginRepository _loginRepository;
  CheckLoginUseCase(this._loginRepository);
  @override
  Future<Token?> call(NoParams params) async {
    final checkLoggedIn = await _loginRepository.checkLogin();
    return checkLoggedIn;
  }
}
