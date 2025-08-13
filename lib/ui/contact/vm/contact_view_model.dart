import 'package:base_flutter/data/models/update_number/update_number_request.dart';
import 'package:base_flutter/data/network/api_response.dart';
import 'package:base_flutter/helpers/device_type.dart';
import 'package:base_flutter/ui/contact/navigator/contact_navigator.dart';
import 'package:flutter/material.dart';

import '../../../base/base_view_model.dart';
import '../../../helpers/mixin/auth_mixin.dart';

class EditContactViewModel extends BaseViewModel<EditContactNavigator> {
  final TextEditingController phoneController = TextEditingController();
  bool isPhoneValid = false;
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  ApiResponse<String> updateNumberResponse = ApiResponse.stopped();

  EditContactViewModel() {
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

  Future<void> callUpdateNumberApi() async {
    _setUpdateNumberResponse(ApiResponse.loading());
    final mobileNumber = await AuthMixin.getMobileNumber();
    print("phoneNumber ${phoneController.text.trim()} ${mobileNumber}");

    webApi
        .changeNumber(
            UpdateNumberRequest(phoneNumber: mobileNumber.toString()))
        .then((value) => onUpdateNumberSuccess(value))
        .onError((error, stackTrace) => onError(error.toString()));
  }

  _setUpdateNumberResponse(ApiResponse<String> response) {
    updateNumberResponse = response;
    notifyListeners();
  }

  onUpdateNumberSuccess(String response) async {
    _setUpdateNumberResponse(ApiResponse.completed(response));
    getNavigator().navigateToOtpVerify();
  }

  onError(String message) {
    _isLoading = false;
    _setUpdateNumberResponse(ApiResponse.error(message));
    getNavigator().onError(message);
  }
}
