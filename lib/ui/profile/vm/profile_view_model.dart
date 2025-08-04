import 'dart:convert';
import 'dart:io';

import 'package:base_flutter/base/base_view_model.dart';
import 'package:base_flutter/data/models/userProfile/user_profile_response.dart';
import 'package:base_flutter/data/network/api_end_points.dart';
import 'package:base_flutter/helpers/mixin/auth_mixin.dart';
import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';

import '../../../data/network/api_response.dart';
import '../navigator/profile_navigator.dart';
import 'package:http/http.dart' as http;
class ProfileViewModel extends BaseViewModel<ProfileNavigator> with AuthMixin{

  String firstName = '';
  String lastName = '';
  int age = 0;
  String profileImage = '';
  String kycFile = '';
  String promptName = '';
  String shortBio = '';
  String gender='';
  String phoneNumber='';
  String selectedKycFileName = '';
  PlatformFile? selectedKycFile;
  ApiResponse<UserProfileResponse> postProfileResponse = ApiResponse.stopped();
  UserProfileResponse? userProfileResponseDetails;

  Future<void> callGetUserProfileApi() async {
    _setProfileResponse(ApiResponse.loading());

    webApi
        .getUserProfile()
        .then((value) => onProfileSuccess(value))
        .onError((error, stackTrace) => onError(error.toString()));
  }

  _setProfileResponse(ApiResponse<UserProfileResponse> response) {
    postProfileResponse = response;
    notifyListeners();
  }

  onProfileSuccess(UserProfileResponse response) async {
    _setProfileResponse(ApiResponse.completed(response));
    userProfileResponseDetails = response;
    firstName = response.firstName ?? "";
    lastName = response.lastName ?? "";
    age = response.age ?? 0;
    shortBio = response.shortBio ?? "";
    kycFile = response.kycFile ?? "";
    profileImage = response.profileImage ?? "";
    promptName = response.promtName ?? "";
    gender=response.gender??"";
    phoneNumber = response.phoneNumber ?? "";
    promptName=response.promtName??"";
  }

  onError(String message) {
    _setProfileResponse(ApiResponse.error(message));
    getNavigator().onError(message);
  }
  Future<void> callLogoutApi() async {
    try {
      final message = await webApi.logout(); // calls your logout() function
      await clearToken();
      getNavigator().onLogoutSuccess(message); // navigate or show toast
      getNavigator().navigateToLogin();
    } catch (e) {
      getNavigator().onError("Logout failed. Please try again.");
    }
  }

}
