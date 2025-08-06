import 'dart:async';

import 'package:base_flutter/data/models/otp_verify/otp_verify_request.dart';
import 'package:base_flutter/data/models/otp_verify/otp_verify_response.dart';
import 'package:base_flutter/data/models/update_number/update_number_request.dart';
import 'package:base_flutter/ui/code_verification/navigator/code_verification_navigator.dart';
import 'package:flutter/cupertino.dart';

import '../../../base/base_view_model.dart';
import '../../../data/network/api_response.dart';

class CodeVerificationViewModel
    extends BaseViewModel<CodeVerificationNavigator> {
  TextEditingController otpController = TextEditingController();
  int secondsRemaining = 30;
  Timer? _timer;
  String? phoneNumber;

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  void startCountdown() {
    secondsRemaining = 30;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (secondsRemaining == 0) {
        timer.cancel();
      } else {
        secondsRemaining--;
        notifyListeners();
      }
    });
  }
  // @override
  // void dispose() {
  //   _timer?.cancel();
  //   otpController.dispose();
  //   super.dispose();
  // }

  Future<void> resendCode()async {
    startCountdown();
    try{
      String responseMessage=await webApi.resendOTP(UpdateNumberRequest(phoneNumber: phoneNumber??""));
      getNavigator().onOTPResent(responseMessage);
    }catch(e){
      getNavigator().onError("Failed to send otp: $e");
    }
  }

  bool isOtpValid = false;
  void validateOtpLength(String value) {
    if (value.length == 4) {
      isOtpValid = true;
    } else {
      isOtpValid = false;
    }
    notifyListeners();
  }

  ApiResponse<OTPVerifyResponse> otpResponse = ApiResponse.stopped();

  Future<void> callOtpVerifyApi({String? otp}) async {
    _setOtpResponse(ApiResponse.loading());

    webApi
        .otpVerify(OTPVerifyRequest(phoneNumber: phoneNumber, otp: otp))
        .then((value) => onOTPSuccess(value))
        .onError((error, stackTrace) => onError(error.toString()));
  }

  _setOtpResponse(ApiResponse<OTPVerifyResponse> response) {
    otpResponse = response;
    notifyListeners();
  }

  onOTPSuccess(OTPVerifyResponse response) async {
    saveAuthToken(response.token?.accessToken ?? "");
    saveCompleteProfile(response.profileCompleted ?? false);
    print("isCom ${response.profileCompleted}");
    print("isCom ${response}");
    getNavigator().navigateToPage(response.profileCompleted ?? false);
    _setOtpResponse(ApiResponse.completed(response));
  }

  onError(String message) {
    _isLoading = false;
    _setOtpResponse(ApiResponse.error(message));
    getNavigator().onError(message);
  }
  @override
  void dispose() {
    _timer?.cancel();
    otpController.dispose();
    super.dispose();
  }
}
