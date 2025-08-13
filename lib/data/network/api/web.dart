import 'package:base_flutter/data/models/accept_reject_message_request/accept_reject_message.dart';
import 'package:base_flutter/data/models/account_status/account_status_request.dart';
import 'package:base_flutter/data/models/chat_history_response/chat_history_response.dart';
import 'package:base_flutter/data/models/contact_us/contact_us_request.dart';
import 'package:base_flutter/data/models/dashboard/dashboard_response.dart';
import 'package:base_flutter/data/models/faq/faq_response.dart';
import 'package:base_flutter/data/models/interaction_prompt/interaction_prompt_response.dart';
import 'package:base_flutter/data/models/login/login_request.dart';
import 'package:base_flutter/data/models/notification/notification_request.dart';
import 'package:base_flutter/data/models/otp_verify/otp_verify_request.dart';
import 'package:base_flutter/data/models/otp_verify/otp_verify_response.dart';
import 'package:base_flutter/data/models/prompt/prompt_response.dart';
import 'package:base_flutter/data/models/request_response/request_response.dart';
import 'package:base_flutter/data/models/send_message_request/send_message_request.dart';
import 'package:base_flutter/data/models/update_number/update_number_request.dart';
import 'package:base_flutter/data/models/userProfile/user_profile_request.dart';
import 'package:base_flutter/data/models/userProfile/user_profile_response.dart';
import 'package:base_flutter/data/models/venue_details/venue_detail_response.dart';

import '../../models/connection_accept_reject/connection_accept_reject_request.dart';
import '../../models/start_connection/start_user_connection_response.dart';
import '../../models/userProfile/upload_image.dart';
import '../../models/user_check_in_out/user_check_in_out_request.dart';

abstract class WebApi {
  //Login
  Future<String> login(LoginRequest request);
  Future<OTPVerifyResponse> otpVerify(OTPVerifyRequest request);
  Future<String> mobileVerify(OTPVerifyRequest request);
  Future<FaqResponse> getFaq();
  Future<InteractionPromptResponse> getInteractionPrompt();
  Future<PromptResponse> getPrompts();
  Future<String> deactivateAccount(AccountStatusRequest request);
  Future<String> notificationRequest(NotificationRequest request);
  Future<String> contactUs(ContactUsRequest request);
  Future<String> addUserProfile(UserProfileRequest request);
  Future<UserProfileResponse> getUserProfile();
  Future<DashboardResponse> getDashboard();
  Future<String> logout();
  Future<String> sendConnectRequest(ConnectionAcceptRejectRequest request);
  Future<String> sendMessageRequest(SendMessageRequest request);
  Future<RequestResponse> getConnectionRequests({Map<String, dynamic>? queryData});
  Future<String> acceptRejectRequest(AcceptRejectRequest request);
  Future<VenueDetailResponse> getVenueDetails();
  Future<String> userCheckInOut(UserCheckInOutRequest request);
  Future<StartUserConnectionResponse> startConnection();
  Future<String> changeNumber(UpdateNumberRequest request);
  Future<String> resendOTP(UpdateNumberRequest request);
  Future<ChatResponse> getUserChats({Map<String,dynamic>? queryData});
  Future<UploadProfileResponse> uploadProfileImage(UploadProfileRequest request);
}