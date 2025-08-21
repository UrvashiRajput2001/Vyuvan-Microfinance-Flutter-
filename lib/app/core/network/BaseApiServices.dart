// ignore_for_file: file_names

abstract class BaseApiServices {
  Future<dynamic> getGetApiResponse(String url);
  Future<dynamic> getPostApiResponse(String url, dynamic data);

  Future<dynamic> getGetApiResponse2(String url,dynamic header);
  Future<dynamic> getPostApiResponse2(String url, dynamic data, dynamic header);
  Future<dynamic> getPostApiResponse3(String url, dynamic data, dynamic header);

  Future<dynamic>getGetQueryResponse(String url,dynamic queryParameters);
}