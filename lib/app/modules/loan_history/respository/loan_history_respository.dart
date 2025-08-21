

import 'package:http/http.dart' as http;
import 'package:path/path.dart';

import '../../../core/network/BaseApiServices.dart';
import '../../../core/network/NetworkApiService.dart';
import '../../../routes/app_url.dart';

class LoanHistoryRespository{
  BaseApiServices _apiServices = NetworkApiService();

  Future<dynamic> pendingLoanApi(dynamic headers) async {
    try {
      dynamic response =
      await _apiServices.getGetApiResponse2(AppUrl.pendingLoanApi, headers);
      print('pay 0000 $response');
      return response;
    } catch (e) {
      rethrow;
    }
  }



}