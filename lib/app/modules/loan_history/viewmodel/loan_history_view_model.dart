import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:vyuvan_microfinance/app/modules/kyc/model/fetch_user_details_model.dart';
import 'package:vyuvan_microfinance/app/modules/kyc/model/kyc_details.dart';
import 'package:vyuvan_microfinance/app/modules/kyc/respository/kyc_respository.dart';
import 'package:vyuvan_microfinance/app/modules/kyc/view/kyc_completed.dart';
import 'package:vyuvan_microfinance/app/modules/loan_history/respository/loan_history_respository.dart';

import '../../../components/utills/utils.dart';
import '../model/loan_history_pending_model.dart';

class LoanHistoryViewModel with ChangeNotifier{
  final _myRepo = LoanHistoryRespository();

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

  LoanResponse? _loanHistoryResponse;
  LoanResponse? get loanHistoryResponse => _loanHistoryResponse;






  Future<void> pendingLoanApi(dynamic header ,BuildContext context) async {
    try {

      setOtpLoading(true); // Start loading indicator

      // Await API response
      final dynamic response = await _myRepo.pendingLoanApi(header);

      print('$response');

      if(response['subCode'] == 200){

        _loanHistoryResponse = LoanResponse.fromJson(response);


      }else{
        Utils.flushBarErrorMessage(response['message'], context);
      }
    }catch(error, stackTrace){
      // Handle exceptions
      setOtpLoading(false);

      // Utils.flushBarErrorMessage('An error occurred: Server Error', context);
      if (kDebugMode) {
        print("pendingLoanApi exception: ${error.toString()}");
        print("STACK TRACE: ${stackTrace.toString()}");
      }
    }

  }



}