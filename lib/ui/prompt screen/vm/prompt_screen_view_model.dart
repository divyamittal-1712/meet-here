import 'package:base_flutter/base/base_view_model.dart';
import 'package:base_flutter/data/models/connect_request/connect_request.dart';
import 'package:base_flutter/data/models/interaction_prompt/interaction_prompt_response.dart';
import 'package:base_flutter/data/network/api_response.dart';
import 'package:base_flutter/data/network/status.dart';
import 'package:base_flutter/helpers/device_type.dart';

import '../navigator/prompt_screen_navigator.dart';

class PromptScreenViewModel extends BaseViewModel<PromptScreenNavigator> {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<InteractionPrompts> interactionPromptData = [];
  ApiResponse<InteractionPromptResponse> interactionPromptResponse = ApiResponse.stopped();

  Future<void> callGetInteractionPrompt() async {

    String? deviceType = await getDeviceType();
    print("Device type: $deviceType");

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



    // Update state
    interactionPromptData = prompts;
    _isLoading = false;
    interactionPromptResponse = ApiResponse.completed(response);

    // Notify UI to rebuild
    notifyListeners();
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



  Future<String> sendConnectRequest(ConnectRequest request) async {

    try {
      final response = await webApi.sendConnectRequest(request);
      return response;
    } catch (e) {
      rethrow;
    }
  }
}