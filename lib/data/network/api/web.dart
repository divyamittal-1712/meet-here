import 'package:base_flutter/data/models/account_status/account_status_request.dart';
import 'package:base_flutter/data/models/contact_us/contact_us_request.dart';
import 'package:base_flutter/data/models/dashboard/dashboard_response.dart';
import 'package:base_flutter/data/models/faq/faq_response.dart';
import 'package:base_flutter/data/models/login/login_request.dart';
import 'package:base_flutter/data/models/notification/notification_request.dart';
import 'package:base_flutter/data/models/otp_verify/otp_verify_request.dart';
import 'package:base_flutter/data/models/otp_verify/otp_verify_response.dart';
import 'package:base_flutter/data/models/prompt/prompt_response.dart';
import 'package:base_flutter/data/models/userProfile/user_profile_request.dart';
import 'package:base_flutter/data/models/userProfile/user_profile_response.dart';
import 'package:base_flutter/data/models/venue_details/venue_detail_response.dart';

import '../../models/start_connection/start_user_connection_response.dart';
import '../../models/user_check_in_out/user_check_in_out_request.dart';

abstract class WebApi {
  //Login
  Future<String> login(LoginRequest request);
  Future<OTPVerifyResponse> otpVerify(OTPVerifyRequest request);
  Future<FaqResponse> getFaq();
  Future<PromptResponse> getPrompts();
  Future<String> deactivateAccount(AccountStatusRequest request);
  Future<String> notificationRequest(NotificationRequest request);
  Future<String> contactUs(ContactUsRequest request);
  Future<String> addUserProfile(UserProfileRequest request);
  Future<UserProfileResponse> getUserProfile();
  Future<DashboardResponse> getDashboard();
  Future<String> logout();
  Future<VenueDetailResponse> getVenueDetails();
  Future<String> userCheckInOut(UserCheckInOutRequest request);
  Future<StartUserConnectionResponse> startConnection();

}