import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:vyuvan_microfinance/app/modules/auth/otp/view/otp_view.dart';

import '../../../../components/utills/utils.dart';
import '../respository/sign_up_respository.dart';

class SignUpViewModel with ChangeNotifier{

  final _myRepo = SignUpRespository();

  bool _loading = false;
  bool get loading => _loading;

  bool _signUpLoading = false;
  bool get signUpLoading => _signUpLoading;

  setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  setSignUpLoading(bool value) {
    _signUpLoading = value;
    notifyListeners();
  }



  Future<void> signUpApi(dynamic data,String name,String mobile,String email,String password,BuildContext context) async {
    // try {
      // final isConnected = await NetworkAvailability.chkStatus();
      // if (!isConnected) {
      //   Utils.flushBarErrorMessage('No internet connection', context);
      //   return;
      // }
      setLoading(true); // Start loading indicator

      // Await API response
      final dynamic response = await  _myRepo.signUpApi(data);

      print('$response');

      if(response['subCode'] == 201){

        print('${response['statxus']}');

        setLoading(false);
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => OTPView(name: name ,email: email,password: password,mobile: mobile ,)),
          );

      }else{
        Utils.flushBarErrorMessage(response['message'], context);
      }
    // }catch(error, stackTrace){
    //   // Handle exceptions
    //   setLoading(false);
    //
    //   // Utils.flushBarErrorMessage('An error occurred: ${error.toString()}', context);
    //   if (kDebugMode) {
    //     print("signUp exception: ${error.toString()}");
    //     print("STACK TRACE: ${stackTrace.toString()}");
    //   }
    // }



  }



}