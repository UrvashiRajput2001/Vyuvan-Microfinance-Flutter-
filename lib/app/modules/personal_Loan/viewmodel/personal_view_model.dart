import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:vyuvan_microfinance/app/modules/loan_history/view/loan_history_view.dart';
import 'package:vyuvan_microfinance/app/modules/personal_Loan/respository/personal_respository.dart';

import '../model/loan_details_model.dart';

class PersonalViewModel with ChangeNotifier{
  final _myRepo = PersonalRespository();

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

  LoanDetailsResponse ? _loanDetailsResponse;
  LoanDetailsResponse ? get loanDetailsResponse => _loanDetailsResponse;



  Future<void> applyPersonalLoan(dynamic data, dynamic headers ,BuildContext context) async {
    try {

      setOtpLoading(true); // Start loading indicator

      // Await API response
      final dynamic response = await _myRepo.applyPersonalLoan(data,headers);

      print('$response');

      if(response['subCode'] == 200){

        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => LoanHistoryView()),
        );

      }else{
        // Show error message
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(response['message']),backgroundColor: Colors.green,),
        );
      }



    }catch(error, stackTrace){
      // Handle exceptions
      setOtpLoading(false);

      if (kDebugMode) {
        print("applyPersonalLoan exception: ${error.toString()}");
        print("STACK TRACE: ${stackTrace.toString()}");
      }
    }

  }

  Future<void> loanDetailsApi(String loanId ,dynamic headers, BuildContext context) async {
    try {
      setOtpLoading(true); // Start loading indicator

      // Await API response
      final dynamic response = await _myRepo.loanDetailsApi(loanId,headers);

      print('Loan Details $response');

      if(response['subCode'] == 200){

        setOtpLoading(false);
        if (kDebugMode) {
          print("loanDetailsApi response: ${response.toString()}");

        }
        _loanDetailsResponse = LoanDetailsResponse.fromJson(response);
        // Handle successful response
        // You can update your model or state here

      }else{
        setOtpLoading(false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(response['message']),backgroundColor: Colors.red,),
        );
      }

    }catch(error, stackTrace){
      // Handle exceptions
      setOtpLoading(false);

      if (kDebugMode) {
        print("loanDetailsApi exception: ${error.toString()}");
        print("STACK TRACE: ${stackTrace.toString()}");
      }
    }

  }





}