

import 'package:http/http.dart' as http;
import 'package:path/path.dart';

import '../../../core/network/BaseApiServices.dart';
import '../../../core/network/NetworkApiService.dart';
import '../../../routes/app_url.dart';

class PersonalRespository{
  BaseApiServices _apiServices = NetworkApiService();



  Future<dynamic> applyPersonalLoan(dynamic data, dynamic headers) async {
    try {
      print('personal before $data');
      dynamic response =
      await _apiServices.getPostApiResponse3(AppUrl.applyPersonalLoan, data,headers);
      print('personal Loan $data');
      return response;
    } catch (e) {
      rethrow;
    }
  }


  Future<dynamic> loanDetailsApi(String loanId ,dynamic headers) async {
    try {
      dynamic response =
      await _apiServices.getGetApiResponse2(AppUrl.loanDetailsApi+loanId, headers);
      print('personal Loan History $response');
      return response;
    } catch (e) {
      rethrow;
    }
  }




}