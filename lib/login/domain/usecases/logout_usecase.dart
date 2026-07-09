import 'package:testapiprj/base/base_usecase.dart';
import 'package:testapiprj/login/domain/repositories/login_repository.dart';
import 'package:testapiprj/login/domain/usecases/login_usecase.dart';

class LogoutUseCase extends BaseUseCase<void, NoParams> {
  LoginRepository _loginRepository;
  LogoutUseCase(this._loginRepository);

  @override
  Future<void> call(NoParams params) async {
    await _loginRepository.logout();
  }
}
