enum LoginStatus { initial, loading, success, failure, isLoggedIn }

class LoginState {
  final LoginStatus status;
  final String errorMessage;
  LoginState({required this.status, this.errorMessage = ""});
  LoginState copyWith({LoginStatus? status, String? errorMessage}) {
    return LoginState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
