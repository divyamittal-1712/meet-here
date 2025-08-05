import 'dart:convert';

import 'package:base_flutter/data/models/account_status/account_status_request.dart';
import 'package:base_flutter/data/models/contact_us/contact_us_request.dart';
import 'package:base_flutter/data/models/faq/faq_response.dart';
import 'package:base_flutter/data/models/login/login_request.dart';
import 'package:base_flutter/data/models/notification/notification_request.dart';
import 'package:base_flutter/data/models/otp_verify/otp_verify_request.dart';
import 'package:base_flutter/data/models/otp_verify/otp_verify_response.dart';
import 'package:base_flutter/data/models/prompt/prompt_response.dart';
import 'package:base_flutter/data/models/userProfile/user_profile_request.dart';
import 'package:base_flutter/data/models/userProfile/user_profile_response.dart';
import 'package:base_flutter/data/network/api/web.dart';
import 'package:base_flutter/data/network/api_end_points.dart';
import 'package:base_flutter/data/network/services/base_api_service.dart';
import 'package:base_flutter/data/network/services/network_api_service.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../models/dashboard/dashboard_response.dart';
import '../../models/start_connection/start_user_connection_response.dart';
import '../../models/user_check_in_out/user_check_in_out_request.dart';
import '../../models/venue_details/venue_detail_response.dart';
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
  Future<PromptResponse> getPrompts() async {
    try {
      // Raw response from API
      final rawResponse = await _apiService.getResponse(ApiEndPoints.prompt);

      print("Raw API Response: $rawResponse");

      if (rawResponse is Map<String, dynamic>) {
        // Parse response directly
        final parsedResponse = PromptResponse.fromJson(rawResponse);
        print("Parsed PromptResponse: ${parsedResponse.toJson()}");
        return parsedResponse;
      } else if (rawResponse is ApiResponse) {
        final map = rawResponse.data;

        if (map is Map<String, dynamic>) {
          final parsedResponse = PromptResponse.fromJson(map);
          print("Parsed PromptResponse from ApiResponse: ${parsedResponse.toJson()}");
          return parsedResponse;
        } else {
          throw Exception("ApiResponse data is not a Map<String, dynamic>");
        }
      } else {
        throw Exception("Unexpected response format: ${rawResponse.runtimeType}");
      }
    } catch (e) {
      print("Error while fetching prompts: $e");
      rethrow;
    }
  }

  @override
  Future<String> notificationRequest(NotificationRequest request) async {
    try {
      dynamic response =
      await _apiService.sendRequest(ApiEndPoints.notification, request);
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
  Future<String> logout() async {
    try {
      dynamic response =
      await _apiService.sendRequest(ApiEndPoints.logout,{});
      final jsonData = (response as ApiResponse).message ?? "";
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
  @override
  Future<VenueDetailResponse> getVenueDetails({Map<String, dynamic>? queryData}) async {
    try {
      dynamic response =
      await _apiService.getResponse(ApiEndPoints.venueDetails,queryString: queryData);
      final jsonData = VenueDetailResponse.fromJson((response as ApiResponse).data);
      return jsonData;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<String> userCheckInOut(UserCheckInOutRequest request) async {
    try {
      dynamic response =
      await _apiService.sendRequest(ApiEndPoints.checkInOutVenue, request);
      final jsonData = (response as ApiResponse).message ?? "";
      return jsonData;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<StartUserConnectionResponse> startConnection({Map<String, dynamic>? queryData}) async {
    try {
      dynamic response =
      await _apiService.getResponse(ApiEndPoints.startConnecting,queryString: queryData);
      final jsonData = StartUserConnectionResponse.fromJson((response as ApiResponse).data);
      return jsonData;
    } catch (e) {
      rethrow;
    }
  }
}
