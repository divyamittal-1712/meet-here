import 'dart:convert';
import 'dart:io';

import 'package:base_flutter/data/network/api_end_points.dart';
import 'package:base_flutter/data/network/api_response.dart';
import 'package:base_flutter/data/network/services/base_api_service.dart';
import 'package:base_flutter/helpers/mixin/auth_mixin.dart';
import 'package:http/http.dart' as http;

import '../app_exception.dart';

class NetworkApiService extends BaseApiService {
  @override
  Future getResponse(String endPoint,
      {Map<String, dynamic>? queryString}) async {
    dynamic responseJson;
    var token = await AuthMixin.getAuthToken() ?? "";

    // Convert queryString values to strings
    final queryParameters = queryString?.map((key, value) => MapEntry(key, value.toString()));

    print(" Token:: $token, query $queryString , baseurl ${ApiEndPoints.baseUrl}, appUrl ${ApiEndPoints.appUrl}$endPoint}");
    var url = Uri.https(ApiEndPoints.baseUrl,"${ApiEndPoints.appUrl}$endPoint", queryParameters);
    print("url generate $url");
    try {
      final response = await http.get(
          url,
          headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer ${token ?? ""}"
          }
      );
      responseJson = returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    return responseJson;
  }

  @override
  Future sendRequest<T>(String endPoint, T? params) async {
    var token = await AuthMixin.getAuthToken() ?? "";

    ApiResponse responseJson;
    print("Request :: ${jsonEncode(params)} Token:: $token");

    var url = Uri.https(
        ApiEndPoints.baseUrl, "${ApiEndPoints.appUrl}$endPoint");
    print("url generate $url");

    try {
      final response = await http.post(url, body: jsonEncode(params), headers: {
        "Content-Type": "application/json",
        "Accept": "application/json",
        "Authorization": "Bearer $token"
      });
      responseJson = returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    } on UnauthorisedException {
      rethrow;
    } on ApiException {
      rethrow;
    }
    return responseJson;
  }

  dynamic returnResponse(http.Response httpResponse) {
    print("statusCode ${httpResponse.statusCode}");
    dynamic responseJson = jsonDecode(httpResponse.body);
    var response = ApiResponse.fromJson(responseJson);
    switch (httpResponse.statusCode) {
      case 200:
        dynamic responseJson = jsonDecode(httpResponse.body);
        print("Response: $responseJson");
        var response = ApiResponse.fromJson(responseJson);

        if (response.code != 200) {
          throw ApiException(response.message);
        }
        return ApiResponse.fromJson(responseJson);
      case 400:
        dynamic responseJson = jsonDecode(httpResponse.body);

        var response = ApiResponse.fromJson(responseJson);

        if (response.code != 200) {
          throw ApiException(response.message);
        }
        return ApiResponse.fromJson(responseJson);
      case 401:
        throw UnauthorisedException(httpResponse.statusCode.toString());
      case 422:
        throw ApiException(response.message);
      case 403:
        throw UnauthorisedException(httpResponse.body.toString());
      case 404:
        throw UnauthorisedException(httpResponse.body.toString());
      case 500:
      default:
        throw FetchDataException(
            'Error occured while communication with server' +
                ' with status code : ${httpResponse.statusCode}');
    }
  }
}
