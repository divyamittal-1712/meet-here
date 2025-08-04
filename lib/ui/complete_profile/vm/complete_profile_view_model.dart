import 'dart:ffi';

import 'package:base_flutter/base/base_view_model.dart';
import 'package:base_flutter/constants/strings.dart';
import 'package:base_flutter/data/models/prompt/prompt_response.dart';
import 'package:base_flutter/data/models/userProfile/user_profile_request.dart';
import 'package:base_flutter/helpers/device_type.dart';
import 'package:base_flutter/ui/complete_profile/navigator/complete_profile_navigator.dart';
import 'package:flutter/cupertino.dart';

import '../../../data/network/api_response.dart';

class CompleteProfileViewModel extends BaseViewModel<CompleteProfileNavigator>{

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController shortBioController = TextEditingController();

  String firstName = '';
  String lastName = '';
  String age = '';
  String shortBio = '';
  List<Prompts> promptList = [];
  int promtCatId = 0;

  ApiResponse<PromptResponse> promptResponse = ApiResponse.stopped();
  void updateFirstName(String value) {
    firstName = value;
    print("firstName $firstName");
  }
  void updateLastName(String value) {
    lastName = value;
  }
  void updateAge(String value) {
    age = value;
  }
  void updateShortBio(String value) {
    shortBio = value;
  }

  ApiResponse<String> postProfileResponse = ApiResponse.stopped();

  Future<void> callAddUserProfileApi() async {
    _setProfileResponse(ApiResponse.loading());

    webApi
        .addUserProfile(UserProfileRequest(
      firstName: firstName,
      lastName: lastName,
      age: age,
      gender: "female",
      promtCat: 4,
      shortBio: shortBio,
      kycFile: "",
      profileImage: "https://grounded-connections.s3.amazonaws.com/uploads/1/profile_pictures/profile_6867be4aefdb5.jpeg"
    ))
        .then((value) => onProfileSuccess(value))
        .onError((error, stackTrace) => onError(error.toString()));
  }

  _setProfileResponse(ApiResponse<String> response) {
    postProfileResponse = response;
    notifyListeners();
  }

  onProfileSuccess(String response) async {
    _setProfileResponse(ApiResponse.completed(response));
    getNavigator().navigateToScreen();
  }

  onError(String message) {
    _isLoading = false;
    _setProfileResponse(ApiResponse.error(message));
    getNavigator().onError(message);
  }
  Future<void> callGetPrompts() async {
    String? deviceType = await getDeviceType();
    print("deviceType: $deviceType");

    _setPromptResponse(ApiResponse.loading());

    try {
      final response = await webApi.getPrompts();
      print("Faq data is: $response");

      // ✅ Call the success handler
      onPromptSuccess(response);
    } catch (e) {
      _setPromptResponse(ApiResponse.error(e.toString()));
      getNavigator().onError(e.toString());
    }
  }

  _setPromptResponse(ApiResponse<PromptResponse> response) {
    promptResponse = response;
    notifyListeners();
  }

  onPromptSuccess(PromptResponse response) async {
    _setPromptResponse(ApiResponse.completed(response));
    promptList = response.prompts ?? [];
    _isLoading=false;
    notifyListeners();
  }

  onPromptError(String message) {
    _isLoading = false;
    _setPromptResponse(ApiResponse.error(message));
    getNavigator().onError(message);
  }
}