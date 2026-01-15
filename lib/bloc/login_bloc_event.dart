sealed class LoginBlocEvent {}

final class LoginSubmitted extends LoginBlocEvent {
  final String email;
  final String password;
  LoginSubmitted({required this.email,required this.password});
}


final class LogoutSubmitted extends LoginBlocEvent{
  
}