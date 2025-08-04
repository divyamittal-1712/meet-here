import 'package:base_flutter/data/models/contact_us/contact_us_request.dart';
import 'package:base_flutter/data/network/api_response.dart';
import 'package:base_flutter/helpers/device_type.dart';
import 'package:base_flutter/ui/contact%20us/navigator/contact_us_navigator.dart';
import 'package:flutter/cupertino.dart';

import '../../../base/base_view_model.dart';

class ContactUsViewModel extends BaseViewModel<ContactUsNavigator>{
  final TextEditingController messageController = TextEditingController();
  String?subject;
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  ApiResponse<String> contactUsResponse = ApiResponse.stopped();

  LoginViewModel() {
    messageController.addListener(messageController.text.trim);
  }


  Future<void> callContactUsApi({
    required String subject,
    required String message,
  }) async {
    String? deviceType = await getDeviceType();
    print(" deviceType: $deviceType");
    print(" subject: $subject");
    print(" message: $message");

    _setContactUsResponse(ApiResponse.loading());

    webApi
        .contactUs(ContactUsRequest(subject: subject.trim(), message: message.trim()))
        .then((value) => onContactUsSuccess(value))
        .onError((error, stackTrace) => onContactUsError(error.toString()));
  }

  _setContactUsResponse(ApiResponse<String> response) {
    contactUsResponse = response;
    notifyListeners();
  }

  onContactUsSuccess(String response) async {
    _setContactUsResponse(ApiResponse.completed(response));
    getNavigator().successMessage("Success");
  }

  onContactUsError(String message) {
    _isLoading = false;
    _setContactUsResponse(ApiResponse.error(message));
    getNavigator().onError(message);
  }
}