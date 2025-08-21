import 'package:flutter/cupertino.dart' show ChangeNotifier;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vyuvan_microfinance/app/components/utills/sign_model.dart';





class UserViewModel with ChangeNotifier{

  Future<bool> saveTokenUser(String token)async{

    final SharedPreferences sp = await SharedPreferences.getInstance();
    sp.setString('token', token.toString());
    notifyListeners();
    return true ;
  }



  Future<SignupModel> getUser()async{

    final SharedPreferences sp = await SharedPreferences.getInstance();
    final String? token = sp.getString('token');

    return SignupModel(
      token: token.toString(),

    );
  }

  Future<bool> remove()async{

    final SharedPreferences sp = await SharedPreferences.getInstance();
    sp.remove('token');
    return true;

  }


}