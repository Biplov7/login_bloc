import 'package:go_router/go_router.dart';
import 'package:login_bloc/route/my_app_const.dart';
import 'package:login_bloc/screens/home_screen.dart';
import 'package:login_bloc/screens/sign_up.dart';

class MyAppRoute {
  final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: MyAppConst.signUpConst,
        builder: (context, state) {
          return SignUp();
        },
      ),
      GoRoute(
        path: '/home',
        name: MyAppConst.homeConst,
        builder: (context, state) {
          return HomeScreen();
        },
      ),
    ],
  );
}
