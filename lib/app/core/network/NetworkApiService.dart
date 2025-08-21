// ignore_for_file: file_names, prefer_const_constructors, prefer_adjacent_string_concatenation

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;

import 'BaseApiServices.dart';
import 'app_exceptions.dart';

class NetworkApiService extends BaseApiServices {
  Future<dynamic> getGetApiResponse(String url) async {
    print('GET Request URL: $url');
    dynamic responseJson;
    try {
      final response = await http
          .get(Uri.parse(url))
          .timeout(const Duration(seconds: 20));
      responseJson = returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    } on TimeoutException {
      throw FetchDataException('Request timed out. Please try again.');
    } catch (e) {
      throw FetchDataException('Unexpected error occurred: $e');
    }
    return responseJson;
  }

  @override
  Future getPostApiResponse(String url, dynamic data) async {
    print('$url');
    dynamic responseJson;
    try {
      Response response =
      await post(Uri.parse(url), body: data).timeout(Duration(seconds: 30));
      responseJson = returnResponse(response);
      final responseData = jsonDecode(response.body);
      print('${responseData['subCode']}');
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }

    return responseJson;
  }

  dynamic returnResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
      case 201:
        return jsonDecode(response.body);
      case 400:
        // throw BadRequestException(response.body.toString());
        return jsonDecode(response.body);
      case 401:
        throw (response.body.toString());
      case 403:
        throw ForbiddenException(response.body.toString());
      case 404:
        throw NotFoundException(response.body.toString());
      case 405:
        throw MethodNotAllowedException(response.body.toString());
      case 406:
        throw NotAcceptableException(response.body.toString());
      case 408:
        throw RequestTimeoutException(response.body.toString());
      case 409:
        throw ConflictException(response.body.toString());
      case 415:
        throw UnsupportedMediaTypeException(response.body.toString());
      case 422:
        throw UnprocessableEntityException(response.body.toString());
      case 429:
        throw TooManyRequestsException(response.body.toString());
      case 500:
        throw InternalServerErrorException(response.body.toString());
      case 503:
        throw ServiceUnavailableException(response.body.toString());
      case 504:
        throw GatewayTimeoutException(response.body.toString());
      default:
        throw FetchDataException(
          'Unexpected error with status code: ${response.statusCode}',
        );
    }
  }

  @override
  Future postMethodApi(String url) async {
    print('$url');
    dynamic responseJson;
    try {
      Response response =
      await post(Uri.parse(url)).timeout(Duration(seconds: 30));
      responseJson = returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    return responseJson;
  }

  @override
  Future getGetApiResponse2(String url, header) async {
    print('GET Request URL: $url');
    print('Headers: $header');
    dynamic responseJson;

    try {
      final response = await http
          .get(Uri.parse(url), headers: header)
          .timeout(const Duration(seconds: 30));
      responseJson = returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    } on TimeoutException {
      throw FetchDataException('Request timed out. Please try again.');
    } catch (e) {
      throw FetchDataException('Unexpected error occurred: $e');
    }
    print('Response 123: $responseJson');
    return responseJson;
  }

  @override
  Future getPostApiResponse2(String url, dynamic data, dynamic header) async {
    print('$url');
    print('Data: $data');
    dynamic responseJson;
    try {
      Response response = await post(Uri.parse(url), body: data, headers: header)
          .timeout(Duration(seconds: 30));
      responseJson = returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    return responseJson;
  }

  Future getGetQueryResponse(String url, queryParams) async {
    print('$url');
    dynamic responseJson;
    try {
      String queryString = Uri(queryParameters: queryParams).query;
      String finalUrl = "$url?$queryString";
      Response response =
      await get(Uri.parse(finalUrl)).timeout(Duration(seconds: 30));
      responseJson = returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    return responseJson;
  }

  @override
  Future getPostApiResponse3(String url, dynamic data, dynamic header) async {
    print('➡️ URL: $url');
    print('➡️ Raw Data: $data');

    final fullHeader = {
      'Content-Type': 'application/json',
      ...?Map<String, String>.from(header ?? {}),
    };

    print('➡️ Headers: $fullHeader');

    dynamic responseJson;

    try {
      Response response = await post(
        Uri.parse(url),
        body: jsonEncode(data),
        headers: fullHeader,
      ).timeout(const Duration(seconds: 30));

      print("✅ Status Code: ${response.statusCode}");
      print("✅ Response: ${response.body}");

      responseJson = returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }

    return responseJson;
  }
}



class AppException implements Exception {
  final String? message;
  final String? prefix;

  AppException([this.message, this.prefix]);

  @override
  String toString() => '$prefix: $message';
}

class BadRequestException extends AppException {
  BadRequestException([String? message]) : super(message, "400 Bad Request");
}

class UnauthorizedException extends AppException {
  UnauthorizedException([String? message]) : super(message, "401 Unauthorized");
}

class ForbiddenException extends AppException {
  ForbiddenException([String? message]) : super(message, "403 Forbidden");
}

class NotFoundException extends AppException {
  NotFoundException([String? message]) : super(message, "404 Not Found");
}

class MethodNotAllowedException extends AppException {
  MethodNotAllowedException([String? message]) : super(message, "405 Method Not Allowed");
}

class NotAcceptableException extends AppException {
  NotAcceptableException([String? message]) : super(message, "406 Not Acceptable");
}

class RequestTimeoutException extends AppException {
  RequestTimeoutException([String? message]) : super(message, "408 Request Timeout");
}

class ConflictException extends AppException {
  ConflictException([String? message]) : super(message, "409 Conflict");
}

class UnsupportedMediaTypeException extends AppException {
  UnsupportedMediaTypeException([String? message]) : super(message, "415 Unsupported Media Type");
}

class UnprocessableEntityException extends AppException {
  UnprocessableEntityException([String? message]) : super(message, "422 Unprocessable Entity");
}

class TooManyRequestsException extends AppException {
  TooManyRequestsException([String? message]) : super(message, "429 Too Many Requests");
}

class InternalServerErrorException extends AppException {
  InternalServerErrorException([String? message]) : super(message, "500 Internal Server Error");
}

class ServiceUnavailableException extends AppException {
  ServiceUnavailableException([String? message]) : super(message, "503 Service Unavailable");
}

class GatewayTimeoutException extends AppException {
  GatewayTimeoutException([String? message]) : super(message, "504 Gateway Timeout");
}

class FetchDataException extends AppException {
  FetchDataException([String? message]) : super(message, "Error During Communication");
}

