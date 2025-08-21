import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyuvan_microfinance/app/modules/aadhar_verfication/viewmodel/aadhar_verfication_view_model.dart';
import 'package:vyuvan_microfinance/app/modules/home/view/home_view.dart';
import 'package:vyuvan_microfinance/app/modules/home/viewmodel/home_view_model.dart';
import 'package:vyuvan_microfinance/app/modules/kyc/viewmodel/kyc_view_model.dart';
import 'package:vyuvan_microfinance/app/modules/loan_history/viewmodel/loan_history_view_model.dart';
import 'package:vyuvan_microfinance/app/modules/personal_Loan/viewmodel/personal_view_model.dart';

import 'app/components/utills/user_view_model.dart';
import 'app/modules/auth/login/viewmodel/login_view_model.dart';
import 'app/modules/auth/otp/viewmodel/otp_view_model.dart';
import 'app/modules/auth/signup/viewmodel/sign_up_view_model.dart';
import 'app/modules/splash/view/splash_view.dart';
import 'app/routes/routes.dart';
import 'app/routes/routes_name.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
        providers:  [
          Provider(create: (_) => SplashView()),
          ChangeNotifierProvider(create: (_) => UserViewModel()),
          ChangeNotifierProvider(create: (_) => LoginViewModel()),
          ChangeNotifierProvider(create: (_) => OtpViewModel()),
          ChangeNotifierProvider(create: (_) => SignUpViewModel()),
          ChangeNotifierProvider(create: (_) => HomeViewModel()),
          ChangeNotifierProvider(create: (_) => KycViewModel()),
          ChangeNotifierProvider(create: (_) => PersonalViewModel()),
          ChangeNotifierProvider(create: (_) => LoanHistoryViewModel()),
          ChangeNotifierProvider(create: (_) => AadharVerficationViewModel()),
          // ChangeNotifierProvider(create: (_) => PortfolioViewModel()),

        ], child: MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: RoutesName.splash,
      onGenerateRoute: Routes.generateRoute,
    )
    );
  }
}

