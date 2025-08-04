import 'package:base_flutter/data/models/login/login_request.dart';
import 'package:base_flutter/data/models/movies/MoviesMain.dart';
import 'package:base_flutter/data/models/otp_verify/otp_verify_request.dart';
import 'package:base_flutter/data/models/otp_verify/otp_verify_response.dart';
import 'package:base_flutter/data/models/userProfile/user_profile_request.dart';
import 'package:base_flutter/data/models/userProfile/user_profile_response.dart';

abstract class WebApi {
  //Login
  Future<String> login(LoginRequest request);
  Future<OTPVerifyResponse> otpVerify(OTPVerifyRequest request);
  Future<String> addUserProfile(UserProfileRequest request);
  Future<UserProfileResponse> getUserProfile();

}