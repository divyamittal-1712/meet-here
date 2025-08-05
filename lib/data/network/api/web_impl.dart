import 'dart:convert';

import 'package:base_flutter/data/models/account_status/account_status_request.dart';
import 'package:base_flutter/data/models/contact_us/contact_us_request.dart';
import 'package:base_flutter/data/models/faq/faq_response.dart';
import 'package:base_flutter/data/models/login/login_request.dart';
import 'package:base_flutter/data/models/otp_verify/otp_verify_request.dart';
import 'package:base_flutter/data/models/otp_verify/otp_verify_response.dart';
import 'package:base_flutter/data/models/userProfile/user_profile_request.dart';
import 'package:base_flutter/data/models/userProfile/user_profile_response.dart';
import 'package:base_flutter/data/network/api/web.dart';
import 'package:base_flutter/data/network/api_end_points.dart';
import 'package:base_flutter/data/network/services/base_api_service.dart';
import 'package:base_flutter/data/network/services/network_api_service.dart';
import 'package:flutter/material.dart';

import '../../models/dashboard/dashboard_response.dart';
import '../api_response.dart';

class WebApiImpl implements WebApi {
  final BaseApiService _apiService = NetworkApiService();

  @override
  Future<String> login(LoginRequest request) async {
    try {
      dynamic response =
          await _apiService.sendRequest(ApiEndPoints.login, request);
      final jsonData = (response as ApiResponse).message ?? "";
      return jsonData;
    } catch (e) {
      rethrow;
    }
  }
  @override
  Future<OTPVerifyResponse> otpVerify(OTPVerifyRequest request) async {
    try {
      dynamic response =
          await _apiService.sendRequest(ApiEndPoints.otpVerify, request);
      final jsonData =
          OTPVerifyResponse.fromJson((response as ApiResponse).data);
      return jsonData;
    } catch (e) {
      rethrow;
    }
  }
  @override
  Future<FaqResponse> getFaq() async {
    try {
      // `response` is ApiResponse from your ApiService
      final rawResponse = await _apiService.getResponse(ApiEndPoints.faq);

      print("Response: $rawResponse");

      if (rawResponse is Map<String, dynamic>) {
        final jsonData = FaqResponse.fromJson(rawResponse);
        print("JSON: $jsonData");
        return jsonData;
      } else if (rawResponse is ApiResponse) {
        final map = rawResponse.data;
        if (map is Map<String, dynamic>) {
          final jsonData = FaqResponse.fromJson(map);
          print("Parsed FAQ Data: $jsonData");
          return jsonData;
        } else {
          throw Exception("ApiResponse data is not a map");
        }
      } else {
        throw Exception("Unexpected response format");
      }
    } catch (e) {
      print("error msg $e");
      rethrow;
    }
  }
  @override
  Future<String> deactivateAccount(AccountStatusRequest request) async {
    try {
      dynamic response =
      await _apiService.sendRequest(ApiEndPoints.deactivate, request);
      final jsonData = (response as ApiResponse).message ?? "";
      return jsonData;
    } catch (e) {
      rethrow;
    }
  }
  @override
  Future<String> contactUs(ContactUsRequest request) async {
    try {
      dynamic response =
      await _apiService.sendRequest(ApiEndPoints.contactus, request);
      final jsonData = (response as ApiResponse).message ?? "";
      return jsonData;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<String> addUserProfile(UserProfileRequest request) async {
    try {
      dynamic response =
          await _apiService.sendRequest(ApiEndPoints.userProfile_POST, request);
      final jsonData = (response as ApiResponse).message ?? "";
      return jsonData;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<UserProfileResponse> getUserProfile() async {
    try {
      dynamic response =
      await _apiService.getResponse(ApiEndPoints.userProfile_GET);
      final jsonData = UserProfileResponse.fromJson((response as ApiResponse).data);
      return jsonData;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<DashboardResponse> getDashboard({Map<String, dynamic>? queryData}) async {
    try {
      dynamic response =
      await _apiService.getResponse(ApiEndPoints.dashboard,queryString: queryData);
      final jsonData = DashboardResponse.fromJson((response as ApiResponse).data);
      return jsonData;
    } catch (e) {
      rethrow;
    }
  }
}
