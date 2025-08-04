import 'dart:convert';
import 'dart:developer';
import 'package:base_flutter/data/models/login/login_request.dart';
import 'package:base_flutter/data/models/movies/MoviesMain.dart';
import 'package:base_flutter/data/models/otp_verify/otp_verify_request.dart';
import 'package:base_flutter/data/models/otp_verify/otp_verify_response.dart';
import 'package:base_flutter/data/models/userProfile/user_profile_request.dart';
import 'package:base_flutter/data/models/userProfile/user_profile_response.dart';
import 'package:base_flutter/data/network/api/web.dart';
import 'package:base_flutter/data/network/api_end_points.dart';
import 'package:base_flutter/data/network/services/base_api_service.dart';
import 'package:base_flutter/data/network/services/network_api_service.dart';
import 'package:flutter/material.dart';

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
      final jsonData = OTPVerifyResponse.fromJson((response as ApiResponse).data);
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
}
