class LoginState {}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

class LoginLoaded extends LoginState {
  final bool isLogedIn;
  LoginLoaded(this.isLogedIn);
}

class LoginError extends LoginState {
  final String message;
  LoginError(this.message);
}
