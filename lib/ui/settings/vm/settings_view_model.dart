import 'package:base_flutter/data/models/account_status/account_status_request.dart';
import 'package:base_flutter/data/network/api_response.dart';
import 'package:base_flutter/helpers/device_type.dart';
import 'package:base_flutter/ui/settings/navigator/settings_navigator.dart';

import '../../../base/base_view_model.dart';

class SettingsViewModel extends BaseViewModel<SettingsNavigator>{
  ApiResponse<String> deactivateResponse = ApiResponse.stopped();
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> callDeactivateAccountApi({required int type}) async {
    _setDeactivateResponse(ApiResponse.loading());

    try {
      final result = await webApi.deactivateAccount(
        AccountStatusRequest(type: type),
      );
      onDeactivateSuccess(result);
    } catch (error) {
      onDeactivateError(error.toString());
    }
  }



  void _setDeactivateResponse(ApiResponse<String> response) {
    deactivateResponse = response;
    notifyListeners();
  }

  void onDeactivateSuccess(String message) {
    _setDeactivateResponse(ApiResponse.completed(message)); // call your navigator action
  }

  void onDeactivateError(String errorMessage) {
    _isLoading = false;
    _setDeactivateResponse(ApiResponse.error(errorMessage));
    getNavigator().onError(errorMessage);
  }
}