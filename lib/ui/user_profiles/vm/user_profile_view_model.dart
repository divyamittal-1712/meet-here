import 'package:base_flutter/base/base_view_model.dart';
import 'package:base_flutter/ui/user_profiles/navigator/user_profile_navigator.dart';

import '../../../data/models/connection_accept_reject/connection_accept_reject_request.dart';
import '../../../data/models/start_connection/start_user_connection_response.dart';
import '../../../data/network/api_response.dart';

class UserProfileViewModel extends BaseViewModel<UserProfileNavigator> {
  int? venueId;
  List<CheckedInUsers> checkInUser = [];
  String venueAddress = "";
  bool isLoading = true;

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


  Future<void> callStartConnection() async {
    _setStartConnectionResponse(ApiResponse.loading());
    isLoading = true;
    notifyListeners();
    webApi
        .startConnection(queryData: {"venue_id":venueId})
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

  Future<void> sendConnectRequest({int? interactionPromptId,int? userId}) async {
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
}
