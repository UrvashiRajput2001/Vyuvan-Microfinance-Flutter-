import '../../../core/network/BaseApiServices.dart';
import '../../../core/network/NetworkApiService.dart';
import '../../../routes/app_url.dart';

class AadharVerifyRespository{
  BaseApiServices _apiServices = NetworkApiService();

  Future<dynamic> aadharVerificationApi(dynamic data, dynamic headers) async {
    try {
      dynamic response =
      await _apiServices.getPostApiResponse3(AppUrl.aadharVerificationApi, data, headers);
      print('pay 0000 $response');
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<dynamic> aadharOtpVerificationApi(dynamic data, dynamic headers) async {
    try {
      dynamic response =
      await _apiServices.getPostApiResponse2(AppUrl.aadharOtpVerificationApi, data, headers);
      print('pay 0000 $response');
      return response;
    } catch (e) {
      rethrow;
    }
  }
}