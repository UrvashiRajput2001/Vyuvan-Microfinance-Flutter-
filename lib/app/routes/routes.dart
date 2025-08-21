// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import '../modules/auth/login/view/login_view.dart';
import '../modules/home/view/home_view.dart';
import '../modules/splash/view/splash_view.dart';
import 'routes_name.dart';

class Routes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RoutesName.splash:
      return MaterialPageRoute(builder: (BuildContext context) =>  SplashView());
      case RoutesName.login:
        return MaterialPageRoute(
            builder: (BuildContext context) => LoginView());
      case RoutesName.home:
        return MaterialPageRoute(
            builder: (BuildContext context) => HomeView());
      // case RoutesName.history:
      //   return MaterialPageRoute(
      //       builder: (BuildContext context) => HistoryView());
      //
      // case RoutesName.signUp:
      // return MaterialPageRoute(builder: (BuildContext context) =>  SignUpScreen());
      // case RoutesName.navbar:
      //   return MaterialPageRoute(builder: (BuildContext context) => CircularNavBarScreen());
      // case RoutesName.newPassword :
      //   return MaterialPageRoute(builder: (BuildContext context) => NewPasswordView);


      default:
        return MaterialPageRoute(builder: (_) {
          return const Scaffold(
            body: Center(
              child: Text('No route defined'),
            ),
          );
        });
    }
  }
}