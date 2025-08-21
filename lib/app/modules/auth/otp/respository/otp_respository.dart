


import '../../../../core/network/BaseApiServices.dart';
import '../../../../core/network/NetworkApiService.dart';
import '../../../../routes/app_url.dart';

class OTPRespository{

  BaseApiServices _apiServices = NetworkApiService();

  Future<dynamic> otpApi(dynamic data) async {
    try {
      // Construct the full URL with path parameter and query parameters
      final uri = Uri.parse("${AppUrl.otpEndPint}");

      // Call the API with the constructed URI
      dynamic response = await _apiServices.getPostApiResponse(uri.toString(),data);


      return response;
    } catch (e) {
      rethrow;
    }
  }


}