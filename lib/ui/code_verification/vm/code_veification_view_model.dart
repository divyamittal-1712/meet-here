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
    _setOtpResendResponse(ApiResponse.loading());
    print("phoneNumber $phoneNumber");
    try{
       webApi.resendOTP(UpdateNumberRequest(phoneNumber: phoneNumber??""))
          .then((value) => onOTPResendSuccess(value))
          .onError((error, stackTrace) => onError(error.toString()));

    }catch(e){
      getNavigator().onError("Failed to send otp: $e");
    }
  }

  _setOtpResendResponse(ApiResponse<String> response) {
    otpResendResponse = response;
    notifyListeners();
  }

  onOTPResendSuccess(String response) async {
    getNavigator().onOTPResent(response);
    _setOtpResendResponse(ApiResponse.completed(response));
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
  ApiResponse<String> mobileResponse = ApiResponse.stopped();
  ApiResponse<String> otpResendResponse = ApiResponse.stopped();

  Future<void> callOtpVerifyApi({String? otp}) async {
    _setOtpResponse(ApiResponse.loading());

    print("phoneNumber $phoneNumber opt $otp");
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
    if (response.aws != null) {
      saveAWSData(response.aws!);
    }
    getNavigator().navigateToPage(response.profileCompleted ?? false);
    _setOtpResponse(ApiResponse.completed(response));
  }


  Future<void> callMobileVerifyApi({String? otp}) async {
    _setMobileResponse(ApiResponse.loading());

    print("phoneNumber $phoneNumber opt $otp");
    webApi
        .mobileVerify(OTPVerifyRequest(phoneNumber: phoneNumber, otp: otp))
        .then((value) => onMobileSuccess(value))
        .onError((error, stackTrace) => onError(error.toString()));
  }

  _setMobileResponse(ApiResponse<String> response) {
    mobileResponse = response;
    notifyListeners();
  }

  onMobileSuccess(String response) async {
    getNavigator().navigateToLogin(response);
    _setMobileResponse(ApiResponse.completed(response));
  }

  onError(String message) {
    _isLoading = false;
    _setOtpResponse(ApiResponse.error(message));
    _setOtpResendResponse(ApiResponse.error(message));
    _setMobileResponse(ApiResponse.error(message));
    getNavigator().onError(message);
  }

  @override
  void dispose() {
    _timer?.cancel();
    // otpController.dispose();
    super.dispose();
  }
}
