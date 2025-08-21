

import 'package:http/http.dart' as http;
import 'package:path/path.dart';

import '../../../core/network/BaseApiServices.dart';
import '../../../core/network/NetworkApiService.dart';
import '../../../routes/app_url.dart';

class HomeRespository{
  BaseApiServices _apiServices = NetworkApiService();




  Future<dynamic> cachesApi(dynamic headers) async {
    try {
      dynamic response =
      await _apiServices.getGetApiResponse2(AppUrl.cachesApi, headers);
      print('personal Loan History $response');
      return response;
    } catch (e) {
      rethrow;
    }
  }




}