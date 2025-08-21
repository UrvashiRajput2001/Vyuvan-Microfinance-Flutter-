

import 'package:http/http.dart' as http;
import 'package:path/path.dart';

import '../../../core/network/BaseApiServices.dart';
import '../../../core/network/NetworkApiService.dart';
import '../../../routes/app_url.dart';

class KycRespository{
  BaseApiServices _apiServices = NetworkApiService();

  Future<dynamic> fetchUserDetails(dynamic headers) async {
    try {
      dynamic response =
      await _apiServices.getGetApiResponse2(AppUrl.fetchUserDetails, headers);
      print('pay 0000 $response');
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<dynamic> addkycApi(dynamic data, dynamic headers) async {
    print('$headers');
    print('${AppUrl.addKycDetails}');
    print('data : $data');

    try {
      final url = Uri.parse(AppUrl.addKycDetails);

      // Create MultipartRequest
      var request = http.MultipartRequest('POST', url);

      // Add headers
      headers.forEach((key, value) {
        request.headers[key] = value;
      });

      // Add form fields
      data.forEach((key, value) {
        if (value is String) {
          request.fields[key] = value;
          print("$key: $value");
        }
      });

      // Add image files
      if (data['aadhaarFront'] != null) {
        request.files.add(await http.MultipartFile.fromPath(
          'aadhaarFront',
          data['aadhaarFront'],
          filename: basename(data['aadhaarFront']),
        ));
      }

      if (data['aadhaarBack'] != null) {
        request.files.add(await http.MultipartFile.fromPath(
          'aadhaarBack',
          data['aadhaarBack'],
          filename: basename(data['aadhaarBack']),
        ));
      }

      if (data['panImage'] != null) {
        request.files.add(await http.MultipartFile.fromPath(
          'panImage',
          data['panImage'],
          filename: basename(data['panImage']),
        ));
      }

      if (data['statement6Month'] != null) {
        request.files.add(await http.MultipartFile.fromPath(
          'statement6Month',
          data['statement6Month'],
          filename: basename(data['statement6Month']),
        ));
      }
      if (data['cancelCheque'] != null) {
        request.files.add(await http.MultipartFile.fromPath(
          'cancelCheque',
          data['cancelCheque'],
          filename: basename(data['cancelCheque']),
        ));
      }

      // Send the request
      var response = await request.send();

      if (response.statusCode == 201) {
        var responseBody = await response.stream.bytesToString();
        return {'statusCode': response.statusCode, 'body': responseBody};
      } else {
        return {'statusCode': response.statusCode, 'body': 'Error uploading data'};
      }
    } catch (e) {
      rethrow;
    }
  }


  Future<dynamic> fetchKycDetails(dynamic headers) async {
    try {
      dynamic response =
      await _apiServices.getGetApiResponse2(AppUrl.fetchKycDetails, headers);
      print('pay 0000 $response');
      return response;
    } catch (e) {
      rethrow;
    }
  }


}