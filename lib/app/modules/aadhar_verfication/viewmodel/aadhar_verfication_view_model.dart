import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:vyuvan_microfinance/app/modules/aadhar_verfication/respository/aadhar_verify_respository.dart';
import 'package:vyuvan_microfinance/app/modules/aadhar_verfication/view/aadhar_otp_verify.dart';
import 'package:vyuvan_microfinance/app/modules/kyc/view/kyc_view.dart';
import 'package:vyuvan_microfinance/app/modules/personal_Loan/view/personal_loan_view.dart';

import '../../../components/utills/utils.dart';




class AadharVerficationViewModel with ChangeNotifier{
  final _myRepo = AadharVerifyRespository();

  bool _loading = false;
  bool get loading => _loading;

  bool _signUpLoading = false;
  bool get signUpLoading => _signUpLoading;


  setOtpLoading(bool value) {
    _signUpLoading = value;
    notifyListeners();
  }

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  void setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }




  Future<void> aadharVerficationApi(dynamic data, dynamic headers ,BuildContext context) async {
    try {

      setOtpLoading(true); // Start loading indicator

      // Await API response
      final dynamic response = await _myRepo.aadharVerificationApi(data,headers);

      print('$response');

      if(response['subCode'] == 200){



        Fluttertoast.showToast(
          msg:  response['message'],
          toastLength: Toast.LENGTH_SHORT, // or Toast.LENGTH_LONG
          gravity: ToastGravity.BOTTOM,    // or TOP, CENTER
          backgroundColor: Colors.black87,
          textColor: Colors.white,
          fontSize: 16.0,
        );

        print('urva  ${response["item"]}');

        if (response['item']['transaction_id'] != null) {
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(
                builder: (context) =>
                    AadharOtpVerifyView(
                      tranId: response['item']['transaction_id'],)),
                (route) => false,
          );
        }else {
          Utils.flushBarErrorMessage(response['message'], context);
        }




      }else{
        Utils.flushBarErrorMessage(response['message'], context);
      }
    }catch(error, stackTrace){
      // Handle exceptions
      setOtpLoading(false);

      Utils.flushBarErrorMessage('An error occurred: Server Error', context);
      if (kDebugMode) {
        print("aadharVerficationApi exception: ${error.toString()}");
        print("STACK TRACE: ${stackTrace.toString()}");
      }
    }

  }


  Future<void> aadharOtpVerifyApi(dynamic data, dynamic headers ,BuildContext context) async {
    try {

      setOtpLoading(true); // Start loading indicator

      // Await API response
      final dynamic response = await _myRepo.aadharOtpVerificationApi(data, headers);

      print('$response');

      if(response['subCode'] == 200){

        Fluttertoast.showToast(
          msg:  response['message'],
          toastLength: Toast.LENGTH_SHORT, // or Toast.LENGTH_LONG
          gravity: ToastGravity.BOTTOM,    // or TOP, CENTER
          backgroundColor: Colors.black87,
          textColor: Colors.white,
          fontSize: 16.0,
        );

        print('urva  ${response["item"]}');
         Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(
                builder: (context) =>
                    KYCStepperForm(
                    )),
                (route) => false,
          );

      }else{
        Utils.flushBarErrorMessage(response['message'], context);
      }
    }catch(error, stackTrace){
      // Handle exceptions
      setOtpLoading(false);

      Utils.flushBarErrorMessage('An error occurred: Server Error', context);
      if (kDebugMode) {
        print("aadharOtpVerifyApi exception: ${error.toString()}");
        print("STACK TRACE: ${stackTrace.toString()}");
      }
    }

  }


}