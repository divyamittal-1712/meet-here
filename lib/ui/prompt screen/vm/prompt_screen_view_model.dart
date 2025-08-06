import 'package:base_flutter/base/base_view_model.dart';
import 'package:base_flutter/data/models/interaction_prompt/interaction_prompt_response.dart';
import 'package:base_flutter/data/network/api_response.dart';
import 'package:base_flutter/data/network/status.dart';
import 'package:base_flutter/helpers/device_type.dart';

import '../../../data/models/connection_accept_reject/connection_accept_reject_request.dart';
import '../navigator/prompt_screen_navigator.dart';

class PromptScreenViewModel extends BaseViewModel<PromptScreenNavigator> {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<InteractionPrompts> interactionPromptData = [];
  ApiResponse<InteractionPromptResponse> interactionPromptResponse = ApiResponse.stopped();

  Future<void> callGetInteractionPrompt() async {

    String? deviceType = await getDeviceType();

    // Set loading state
    _isLoading = true;
    interactionPromptResponse = ApiResponse.loading();
    notifyListeners();

    try {

      final response = await webApi.getInteractionPrompt();

      // Process the response
      onInteractionPromptSuccess(response);

    } catch (e) {
      _isLoading = false;
      interactionPromptResponse = ApiResponse.error(e.toString());
      notifyListeners();

      // Notify UI about error
      getNavigator().onError(e.toString());
        }
  }

  void onInteractionPromptSuccess(InteractionPromptResponse response) {


    // Extract the data
    final prompts = response.interactionPrompts ?? [];

    // Log each prompt for debugging
    for (int i = 0; i < prompts.length; i++) {
      print("Prompt $i: ${prompts[i].messageText}");
    }

    // Update state
    interactionPromptData = prompts;
    _isLoading = false;
    interactionPromptResponse = ApiResponse.completed(response);


  }

  // Helper methods
  void retryLoadPrompts() {
    callGetInteractionPrompt();
  }

  InteractionPrompts? getPromptByIndex(int index) {
    if (index >= 0 && index < interactionPromptData.length) {
      return interactionPromptData[index];
    }
    return null;
  }

  bool get hasPrompts => interactionPromptData.isNotEmpty;


   int? userId;
   int? venueId;
  ApiResponse<String> userSendResponse = ApiResponse.stopped();

  Future<void> sendConnectRequest({int? interactionPromptId}) async {
    _setSendResponse(ApiResponse.loading());
    notifyListeners();
    webApi
        .sendConnectRequest(ConnectionAcceptRejectRequest(
      venueId: venueId,
      toUserId: userId,
      interactionPromptId: interactionPromptId,
      swipe: 1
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
    _setSendResponse(ApiResponse.error(message));
    getNavigator().onError(message);
  }
}