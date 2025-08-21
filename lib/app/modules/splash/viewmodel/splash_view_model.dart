import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../components/utills/networkavailability.dart';
import '../../../components/utills/sign_model.dart';
import '../../../components/utills/user_view_model.dart';
import '../../../routes/routes_name.dart';

class SplashViewModel{
  Future<SignupModel> getUserDate() => UserViewModel().getUser();

  void checkAuthentication(BuildContext context) async {
    getUserDate().then((value) async {
      print(value.token.toString());

        if (value.token.toString() == 'null' || value.token.toString() == '') {
          await Future.delayed(Duration(seconds: 3));
          Navigator.pushNamedAndRemoveUntil(
            context,
            RoutesName.login,
                (route) => false, // Remove all previous routes
          );
        } else {
          await Future.delayed(Duration(seconds: 3));
          Navigator.pushNamedAndRemoveUntil(
            context,
            RoutesName.home,
                (route) => false, // Remove all previous routes
          );
        }

    }).onError((error, stackTrace) {
      if (kDebugMode) {
        print(error.toString());
      }
    });
  }

  void showAlertDialog(BuildContext context, String title, String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(
                'Ok',
                style: TextStyle(color: Colors.black),
              ),
            ),
          ],
        );
      },
    );
  }
}