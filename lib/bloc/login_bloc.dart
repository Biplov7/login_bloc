import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_bloc/bloc/login_bloc_event.dart';
import 'package:login_bloc/bloc/login_bloc_state.dart';

class LoginBloc extends Bloc<LoginBlocEvent, LoginState> {
  LoginBloc() : super(LoginInitial()) {
    on<LoginSubmitted>(_onLoginSubmitted);

    on<LogoutSubmitted>(_onLogOutSubmitted);
  }

  void _onLoginSubmitted(LoginSubmitted event,Emitter<LoginState> emit) async {
      emit(LoginLoding());
      try {
        await Future.delayed(const Duration(seconds: 1));

        const correctEmail = "bi@gmail.com";
        const correctPassword = "123";

        if (event.email == correctEmail && event.password == correctPassword) {
          emit(LoginSuccess(uID: '${event.email}-${event.password}'));
        } else if (event.email != correctEmail) {
          emit(LoginFailure(message: "Incorrect email"));
        } else if (event.password != correctPassword) {
          emit(LoginFailure(message: "Incorrect password"));
        } else {
          emit(LoginFailure(message: "Incorrect email and password"));
        }
      } catch (e) {
        emit(LoginFailure(message: e.toString()));
      }
    }

    void _onLogOutSubmitted(LogoutSubmitted event,Emitter<LoginState> emit) async {
      emit(LoginLoding());
      try {
        await Future.delayed(Duration(seconds: 1));
        emit(LoginInitial());
      } catch (e) {
        emit(LoginFailure(message: e.toString()));
      }
    }
  }
