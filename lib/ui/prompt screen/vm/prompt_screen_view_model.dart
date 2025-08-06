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
    print("=== STARTING API CALL ===");

    String? deviceType = await getDeviceType();
    print("Device type: $deviceType");

    // Set loading state
    _isLoading = true;
    interactionPromptResponse = ApiResponse.loading();
    notifyListeners();
    print("Loading state set to true, notified listeners");

    try {
      print("Making API call...");
      final response = await webApi.getInteractionPrompt();
      print("API call completed successfully");
      print("Response received: ${response.toString()}");

      // Process the response
      onInteractionPromptSuccess(response);

    } catch (e) {
      print("ERROR in API call: $e");
      _isLoading = false;
      interactionPromptResponse = ApiResponse.error(e.toString());
      notifyListeners();

      // Notify UI about error
      getNavigator().onError(e.toString());
        }
  }

  void onInteractionPromptSuccess(InteractionPromptResponse response) {
    print("=== SUCCESS HANDLER ===");

    // Extract the data
    final prompts = response.interactionPrompts ?? [];
    print("Extracted ${prompts.length} prompts from response");

    // Log each prompt for debugging
    for (int i = 0; i < prompts.length; i++) {
      print("Prompt $i: ${prompts[i].messageText}");
    }

    // Update state
    interactionPromptData = prompts;
    _isLoading = false;
    interactionPromptResponse = ApiResponse.completed(response);

    print("Updated state:");
    print("- isLoading: $_isLoading");
    print("- promptData length: ${interactionPromptData.length}");
    print("- response status: ${interactionPromptResponse.status}");

    // Notify UI to rebuild
    notifyListeners();
    print("Notified listeners - UI should rebuild now");
    print("=== SUCCESS HANDLER COMPLETE ===");
  }

  // Helper methods
  void retryLoadPrompts() {
    print("Retrying to load prompts...");
    callGetInteractionPrompt();
  }

  InteractionPrompts? getPromptByIndex(int index) {
    if (index >= 0 && index < interactionPromptData.length) {
      return interactionPromptData[index];
    }
    return null;
  }

  bool get hasPrompts => interactionPromptData.isNotEmpty;

  // Debug method to check current state
  void printCurrentState() {
    print("=== CURRENT STATE ===");
    print("isLoading: $_isLoading");
    print("promptData length: ${interactionPromptData.length}");
    print("response status: ${interactionPromptResponse.status}");
    print("hasPrompts: $hasPrompts");
    print("====================");
  }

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

  }

  onError(String message) {
    _setSendResponse(ApiResponse.error(message));
    getNavigator().onError(message);
  }
}