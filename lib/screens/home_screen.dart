import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:login_bloc/bloc/login_bloc.dart';
import 'package:login_bloc/bloc/login_bloc_event.dart';
import 'package:login_bloc/bloc/login_bloc_state.dart';
import 'package:login_bloc/route/my_app_const.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: BlocConsumer<LoginBloc, LoginState>(
        listener: (context, state) {
          if (state is LoginInitial) {
            context.goNamed(MyAppConst.signUpConst);
          }
        },
        builder: (context, state) {
          if (state is LoginLoding) {
            return Scaffold(body: Center(child: CircularProgressIndicator()));
          }
          return Padding(
            padding: const EdgeInsets.all(22.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text((state as LoginSuccess).uID),
                SizedBox(height: 28),
                SizedBox(
                  height: 35,
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      context.read<LoginBloc>().add(LogoutSubmitted());
                    },
                    child: Text("Log Out"),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
