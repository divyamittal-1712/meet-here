import 'package:base_flutter/base/base_view_model.dart';
import 'package:base_flutter/data/models/login/login_request.dart';
import 'package:base_flutter/ui/login/navigator/login_navigator.dart';
import 'package:flutter/cupertino.dart';

import '../../../data/network/api_response.dart';
import '../../../helpers/device_type.dart';

class LoginViewModel extends BaseViewModel<LoginNavigator> {
  final TextEditingController phoneController = TextEditingController();
  bool isPhoneValid = false;
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  ApiResponse<String> loginResponse = ApiResponse.stopped();

  LoginViewModel() {
    phoneController.addListener(validatePhone);
  }

  void validatePhone() {
    final phone = phoneController.text.trim();
    bool valid = phone.length >= 5 && RegExp(r'^[0-9]+$').hasMatch(phone);
    // Update condition as per your required phone format
    if (isPhoneValid != valid) {
      isPhoneValid = valid;
      notifyListeners(); // Rebuild UI if changed
    }
    notifyListeners();
  }

  Future<void> callLoginApi() async {
    String? deviceType = await getDeviceType();
    print(" deviceType: $deviceType");
    print(" deviceType: ${phoneController.text.trim()}");
    _setLoginResponse(ApiResponse.loading());

    webApi
        .login(LoginRequest(
            email: "",
            phoneNumber: phoneController.text.trim(),
            deviceToken: "dmntcSs6SWWa62hB7gtytg:APA91bEnQyW1qEVmszx_2r6cM3BAcmW1SDrJOgCC_d6LLb_d3zknpOEKPy8vh6FDMk4DGW8pl6v69yzn7dXw_dzAyDzbkSp0V_HOjnJxhdVZwXGPkbkK90c-dummy",
            deviceType: deviceType,
            socialType: ""))
        .then((value) => onLoginSuccess(value))
        .onError((error, stackTrace) => onLoginError(error.toString()));
  }

  _setLoginResponse(ApiResponse<String> response) {
    loginResponse = response;
    notifyListeners();
  }

  onLoginSuccess(String response) async {
    _setLoginResponse(ApiResponse.completed(response));
    getNavigator().navigateToOtpVerify();
  }

  onLoginError(String message) {
    _isLoading = false;
    _setLoginResponse(ApiResponse.error(message));
    getNavigator().onError(message);
  }
}
