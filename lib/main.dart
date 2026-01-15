import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_bloc/bloc/login_bloc.dart';
import 'package:login_bloc/route/my_app_route.dart';
import 'package:login_bloc/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

final MyAppRoute _appRoute = MyAppRoute();

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginBloc(),
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        routerConfig: _appRoute.router,
        title: 'Flutter Demo',
        theme: AppTheme.lightTheme,
      ),
    );
  }
}
