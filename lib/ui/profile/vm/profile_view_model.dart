import 'package:base_flutter/base/base_view_model.dart';
import 'package:base_flutter/data/models/userProfile/user_profile_response.dart';

import '../../../data/network/api_response.dart';
import '../navigator/profile_navigator.dart';

class ProfileViewModel extends BaseViewModel<ProfileNavigator>{

  String firstName = '';
  String lastName = '';
  int age = 0;
  String profileImage = '';
  String kycFile = '';
  String promptName = '';
  String shortBio = '';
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
  }

  onError(String message) {
    _setProfileResponse(ApiResponse.error(message));
    getNavigator().onError(message);
  }
}
