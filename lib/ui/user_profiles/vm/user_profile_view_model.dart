

import 'package:base_flutter/base/base_view_model.dart';
import 'package:base_flutter/data/models/connection_accept_reject/connection_accept_reject_request.dart';
import 'package:base_flutter/data/models/prompt/prompt_response.dart';
import 'package:base_flutter/data/network/api_response.dart';
import 'package:base_flutter/helpers/device_type.dart';
import 'package:base_flutter/ui/user_profiles/navigator/user_profile_navigator.dart';
import 'package:flutter/material.dart';

import '../../../data/models/start_connection/start_user_connection_response.dart';

class UserProfileViewModel extends BaseViewModel<UserProfileNavigator> {
  int? venueId;
  List<CheckedInUsers> checkInUser = [];
  String venueAddress = "";
  bool isLoading = true;
  List<Prompts> promptList = [];

  void removeCard(int index) {
    if (index >= 0 && index < checkInUser.length) {
      checkInUser.removeAt(index);
      notifyListeners();
    }
  }

  void skipCard(int index) {
    if (index >= 0 && index < checkInUser.length) {
      final skipped = checkInUser[index];
      checkInUser.removeAt(index);
      checkInUser.add(skipped);
      notifyListeners();
    }
  }

  void addCardToEnd(CheckedInUsers card) {
    checkInUser.add(card);
    notifyListeners();
  }
  ApiResponse<StartUserConnectionResponse> startConnectionResponse = ApiResponse.stopped();


  Future<void> callStartConnection({
    List<String>? gender,
    RangeValues? ageRange,
    int? venueId,
    int? interactionPromptId,
  }) async {
    _setStartConnectionResponse(ApiResponse.loading());
    isLoading = true;
    notifyListeners();

    final Map<String, dynamic> query = {
      "venue_id": venueId,
      "gender": gender,
      "here_for": interactionPromptId,
    };

    if (ageRange != null) {
      query["age_range"] = "${ageRange.start.toInt()}-${ageRange.end.toInt()}"; // Example: "18-25"
    }
    print("Query is: $query");
    webApi
        .startConnection(queryData: query)
        .then((value) => onStartConnectionSuccess(value))
        .onError((error, stackTrace) => onError(error.toString()));
  }

  _setStartConnectionResponse(ApiResponse<StartUserConnectionResponse> response) {
    startConnectionResponse = response;
    notifyListeners();
  }

  onStartConnectionSuccess(StartUserConnectionResponse response) async {
    checkInUser = response.checkedInUsers ?? [];
    venueAddress = response.venueName ?? '';
    isLoading = false;
    _setStartConnectionResponse(ApiResponse.completed(response));

  }
  ApiResponse<String> userSendResponse = ApiResponse.stopped();
  ApiResponse<PromptResponse> promptResponse = ApiResponse.stopped();
  Future<void> sendConnectRequest({int? interactionPromptId,int? userId,}) async {
    _setSendResponse(ApiResponse.loading());
    notifyListeners();
    webApi
        .sendConnectRequest(ConnectionAcceptRejectRequest(
        venueId: venueId,
        toUserId: userId,
        interactionPromptId: interactionPromptId,
        swipe: 2
    ))
        .then((value) => onSendResponseSuccess(value))
        .onError((error, stackTrace) => onError(error.toString()));
  }
  _setSendResponse(ApiResponse<String> response) {
    userSendResponse = response;
    notifyListeners();
  }

  onSendResponseSuccess(String response) async {
    _setSendResponse(ApiResponse.completed(response));
    getNavigator().successMessage();
  }
  onError(String message) {
    _setStartConnectionResponse(ApiResponse.error(message));
    getNavigator().onError(message);
    isLoading = false;
    notifyListeners();
  }
  Future<void> callGetPrompts() async {
    String? deviceType = await getDeviceType();
    print("deviceType: $deviceType");

    _setPromptResponse(ApiResponse.loading());

    try {
      final response = await webApi.getPrompts();
      onPromptSuccess(response);
    } catch (e) {
      _setPromptResponse(ApiResponse.error(e.toString()));
      getNavigator().onError(e.toString());
    }
  }

  void _setPromptResponse(ApiResponse<PromptResponse> response) {
    promptResponse = response;
    notifyListeners();
  }

  void onPromptSuccess(PromptResponse response) async {
    _setPromptResponse(ApiResponse.completed(response));
    promptList = response.prompts ?? [];
    isLoading = false;
    notifyListeners();
  }

  void onPromptError(String message) {
    isLoading = false;
    _setPromptResponse(ApiResponse.error(message));
    getNavigator().onError(message);
  }
}
