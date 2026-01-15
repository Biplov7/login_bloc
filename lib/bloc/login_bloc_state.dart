sealed class LoginState {
  const LoginState();
}

final class LoginInitial extends LoginState {}

final class LoginSuccess extends LoginState {
  final String uID;
  LoginSuccess({required this.uID});
}

final class LoginFailure extends LoginState {
  final String message;
  LoginFailure({required this.message});
}


final class LoginLoding extends LoginState{}

