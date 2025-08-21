import '../../../../core/network/BaseApiServices.dart';
import '../../../../core/network/NetworkApiService.dart';
import '../../../../routes/app_url.dart';

class LoginRespository{
  BaseApiServices _apiServices = NetworkApiService();

  Future<dynamic> loginApi(dynamic data) async {
    try {
      dynamic response =
      await _apiServices.getPostApiResponse(AppUrl.loginEndPint, data);
      print('pay 0000 $response');
      return response;
    } catch (e) {
      rethrow;
    }
  }
}