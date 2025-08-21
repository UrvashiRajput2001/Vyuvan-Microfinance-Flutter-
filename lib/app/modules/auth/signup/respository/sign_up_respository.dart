import '../../../../core/network/BaseApiServices.dart';
import '../../../../core/network/NetworkApiService.dart';
import '../../../../routes/app_url.dart';


class SignUpRespository{
  BaseApiServices _apiServices = NetworkApiService();

  Future<dynamic> signUpApi(dynamic data) async {
    try {
      dynamic response =
      await _apiServices.getPostApiResponse(AppUrl.signEndPint, data);
      print('pay 0000 $response');
      return response;
    } catch (e) {
      rethrow;
    }
  }}