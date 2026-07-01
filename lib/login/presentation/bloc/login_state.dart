sealed class LoginState {}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

class LoginSuccess extends LoginState {
  final String token;
  LoginSuccess(this.token);
}

class LoginFailed extends LoginState {
  final String message;
  LoginFailed(this.message);
}

class IsLoggedIn extends LoginState {}
