import 'package:base_flutter/base/base_view_model.dart';
import 'package:base_flutter/data/models/prompt/propmt_response.dart';
import 'package:base_flutter/data/network/api_response.dart';
import 'package:base_flutter/helpers/device_type.dart';

import '../navigator/prompt_screen_navigator.dart';

class PromptScreenViewModel extends BaseViewModel<PromptScreenNavigator> {
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  List<Prompts> promptData=[];

  ApiResponse<PromptResponse> promptResponse = ApiResponse.stopped();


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
    promptData = response.prompts ?? [];
    _isLoading=false;
    notifyListeners();
  }

  onPromptError(String message) {
    _isLoading = false;
    _setPromptResponse(ApiResponse.error(message));
    getNavigator().onError(message);
  }
}
