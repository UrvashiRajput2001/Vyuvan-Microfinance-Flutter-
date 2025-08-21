import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../../../components/utills/user_view_model.dart';
import '../../../../components/utills/utils.dart';
import '../../../home/view/home_view.dart';
import '../respostiory/login_respostiory.dart';



class LoginViewModel with ChangeNotifier{
  final _myRepo = LoginRespository();

  bool _loading = false;
  bool get loading => _loading;

  bool _signUpLoading = false;
  bool get signUpLoading => _signUpLoading;

  setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  setOtpLoading(bool value) {
    _signUpLoading = value;
    notifyListeners();
  }




  Future<void> loginApi(dynamic data ,BuildContext context) async {
    // try {

      setOtpLoading(true); // Start loading indicator

      // Await API response
      final dynamic response = await _myRepo.loginApi(data);

      print('$response');

      if(response['subCode'] == 200){

          print('urvasssss');
          String token = response['item']['token'].toString();
          UserViewModel().saveTokenUser(token);

          print('urvasssss $token');


          Fluttertoast.showToast(
            msg:  response['message'],
            toastLength: Toast.LENGTH_SHORT, // or Toast.LENGTH_LONG
            gravity: ToastGravity.BOTTOM,    // or TOP, CENTER
            backgroundColor: Colors.black87,
            textColor: Colors.white,
            fontSize: 16.0,
          );

          print('urva  ${response["item"]}');

          if( response['item']['token'] != null){
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(
                  builder: (context) =>
                      HomeView(
                      )),
                  (route) => false,
            );

          }




      }else{
        Utils.flushBarErrorMessage(response['message'], context);
      }
    // }catch(error, stackTrace){
      // Handle exceptions
    //   setOtpLoading(false);
    //
    //   Utils.flushBarErrorMessage('An error occurred: Server Error', context);
    //   if (kDebugMode) {
    //     print("LogIn exception: ${error.toString()}");
    //     print("STACK TRACE: ${stackTrace.toString()}");
    //   }
    // }

  }


}