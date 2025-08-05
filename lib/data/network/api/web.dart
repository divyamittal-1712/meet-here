import 'package:base_flutter/data/models/account_status/account_status_request.dart';
import 'package:base_flutter/data/models/contact_us/contact_us_request.dart';
import 'package:base_flutter/data/models/dashboard/dashboard_response.dart';
import 'package:base_flutter/data/models/faq/faq_response.dart';
import 'package:base_flutter/data/models/login/login_request.dart';
import 'package:base_flutter/data/models/otp_verify/otp_verify_request.dart';
import 'package:base_flutter/data/models/otp_verify/otp_verify_response.dart';
import 'package:base_flutter/data/models/userProfile/user_profile_request.dart';
import 'package:base_flutter/data/models/userProfile/user_profile_response.dart';

abstract class WebApi {
  //Login
  Future<String> login(LoginRequest request);
  Future<OTPVerifyResponse> otpVerify(OTPVerifyRequest request);
  Future<FaqResponse> getFaq();
  Future<String> deactivateAccount(AccountStatusRequest request);
  Future<String> contactUs(ContactUsRequest request);
  Future<String> addUserProfile(UserProfileRequest request);
  Future<UserProfileResponse> getUserProfile();
  Future<DashboardResponse> getDashboard();

}