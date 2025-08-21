import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:vyuvan_microfinance/app/modules/kyc/model/fetch_user_details_model.dart';
import 'package:vyuvan_microfinance/app/modules/kyc/model/kyc_details.dart';
import 'package:vyuvan_microfinance/app/modules/kyc/respository/kyc_respository.dart';
import 'package:vyuvan_microfinance/app/modules/kyc/view/kyc_completed.dart';

import '../../../components/utills/user_view_model.dart';
import '../../../components/utills/utils.dart';
import '../../auth/signup/view/sign_up_view.dart';
import '../model/fetch_user_details_model.dart';

class KycViewModel with ChangeNotifier{
  final _myRepo = KycRespository();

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

  FetchUserDetailsModel? _userDataResponse;
  FetchUserDetailsModel? get UserDataResponse => _userDataResponse;

  KycDetailModel? _kycUserDataResponse;
  KycDetailModel? get kycUserDataResponse => _kycUserDataResponse;




  Future<void> fetchUserDetails(dynamic header ,BuildContext context) async {
    try {

      setOtpLoading(true); // Start loading indicator

      // Await API response
      final dynamic response = await _myRepo.fetchUserDetails(header);

      print('fetchUserDetails $response');

      if(response['subCode'] == 200){

        _userDataResponse = FetchUserDetailsModel.fromJson(response);


      }else{
        Utils.flushBarErrorMessage(response['message'], context);


      }
    }catch(error, stackTrace){
      // Handle exceptions
      setOtpLoading(false);
      Provider.of<UserViewModel>(context, listen: false).remove();


      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => SignUpView()),
              (route) => false,
      );

      // Utils.flushBarErrorMessage('An error occurred: Server Error', context);
      if (kDebugMode) {
        print("fetchUserDetails exception: ${error.toString()}");
        print("STACK TRACE: ${stackTrace.toString()}");
      }

    }

  }

  Future<void> addKycApi(dynamic data, dynamic headers, BuildContext context) async {
    try {
      setOtpLoading(true);

      print('kyc data : $data');

      final responseJson = await _myRepo.addkycApi(data, headers);

      print('mRechargeApi u $headers');
      print('Raw API response u : $responseJson');

        final body = jsonDecode(responseJson['body']);
        final items = body['item'];
        
      print('Parsed API response: $items');
      print('Parsed API response message: ${body['message']}');

        // Basic checks
        if (body['message'] == "Kyc Submitted Successfully") {
          Utils.flushBarErrorMessage(body['message'], context);
              print('Success: $items');
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (context) => KycCompleted()),
                    (route) => false,
              );
        } else {
          // ❌ Invalid or empty items
          print('Error: KYC items are empty or missing');
        }


    } catch(error, stackTrace) {
      setOtpLoading(false);
      // Utils.flushBarErrorMessage('An error occurred: ${error.toString()}', context);
      if (kDebugMode) {
        print("addKycApi == ${error.toString()}");
        print("STACK TRACE == ${stackTrace.toString()}");
      }
    }
  }

  Future<void> fetchKycDetails(dynamic header ,BuildContext context) async {
    try {

      setOtpLoading(true); // Start loading indicator

      // Await API response
      final dynamic response = await _myRepo.fetchKycDetails(header);

      print('$response');

      if(response['subCode'] == 200){

        _kycUserDataResponse = KycDetailModel.fromJson(response);


      }else{
        // Utils.flushBarErrorMessage(response['message'], context);
      }
    }catch(error, stackTrace){
      // Handle exceptions
      setOtpLoading(false);

      // Utils.flushBarErrorMessage('An error occurred: Server Error', context);
      if (kDebugMode) {
        print("fetchKycDetails exception: ${error.toString()}");
        print("STACK TRACE: ${stackTrace.toString()}");
      }
    }

  }


}