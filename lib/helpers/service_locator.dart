import 'package:base_flutter/data/network/api/web_impl.dart';
import 'package:base_flutter/ui/code_verification/vm/code_veification_view_model.dart';
import 'package:base_flutter/ui/complete_profile/vm/complete_profile_view_model.dart';
import 'package:base_flutter/ui/contact%20us/vm/contact_us_view_model.dart';
import 'package:base_flutter/ui/contact/vm/contact_view_model.dart';
import 'package:base_flutter/ui/dashboard/vm/home_view_model.dart';
import 'package:base_flutter/ui/faq/vm/faq_view_model.dart';
import 'package:base_flutter/ui/legal%20and%20info/vm/legal_and_info_view_model.dart';
import 'package:base_flutter/ui/login/vm/login_view_model.dart';
import 'package:base_flutter/ui/message/vm/message_view_model.dart';
import 'package:base_flutter/ui/notification/vm/notification_view_model.dart';
import 'package:base_flutter/ui/payment/vm/payment_view_model.dart';
import 'package:base_flutter/ui/people%20at%20venue/vm/people_at_venue_view_model.dart';
import 'package:base_flutter/ui/profile/vm/profile_view_model.dart';
import 'package:base_flutter/ui/prompt%20screen/vm/prompt_screen_view_model.dart';
import 'package:base_flutter/ui/scan%20qr/vm/scanqr_view_model.dart';
import 'package:base_flutter/ui/settings/vm/settings_view_model.dart';
import 'package:base_flutter/ui/subscription/vm/subscription_view_model.dart';
import 'package:base_flutter/ui/user_profiles/vm/user_profile_view_model.dart';
import 'package:base_flutter/ui/venue_list/vm/venue_list_view_model.dart';
import 'package:base_flutter/ui/venue_scanner/vm/venue_scanner_view_model.dart';
import 'package:get_it/get_it.dart';
import '../ui/venue_details/vm/venue_detail_view_model.dart';

final serviceLocator = GetIt.instance;

void setupServices() {
  serviceLocator.registerLazySingleton<WebApiImpl>(() => WebApiImpl());
  serviceLocator.registerFactory<LoginViewModel>(() => LoginViewModel());
  serviceLocator.registerFactory<CompleteProfileViewModel>(
      () => CompleteProfileViewModel());
  serviceLocator.registerFactory<HomeViewModel>(() => HomeViewModel());
  serviceLocator
      .registerFactory<VenueListViewModel>(() => VenueListViewModel());
  serviceLocator
      .registerFactory<VenueDetailViewModel>(() => VenueDetailViewModel());
  serviceLocator.registerFactory<ProfileViewModel>(() => ProfileViewModel());
  serviceLocator.registerFactory<PaymentViewModel>(() => PaymentViewModel());
  serviceLocator
      .registerFactory<PeopleAtVenueViewModel>(() => PeopleAtVenueViewModel());
  serviceLocator
      .registerFactory<SubscriptionViewModel>(() => SubscriptionViewModel());
  serviceLocator
      .registerFactory<PromptScreenViewModel>(() => PromptScreenViewModel());
  serviceLocator.registerFactory<MessageViewModel>(() => MessageViewModel());
  serviceLocator
      .registerFactory<NotificationViewModel>(() => NotificationViewModel());
  serviceLocator.registerFactory<ScanQrViewModel>(() => ScanQrViewModel());
  serviceLocator
      .registerFactory<UserProfileViewModel>(() => UserProfileViewModel());
  serviceLocator
      .registerFactory<EditContactViewModel>(() => EditContactViewModel());
  serviceLocator.registerFactory<CodeVerificationViewModel>(
      () => CodeVerificationViewModel());
  serviceLocator
      .registerFactory<ContactUsViewModel>(() => ContactUsViewModel());
  serviceLocator.registerFactory<FaqViewModel>(() => FaqViewModel());
  serviceLocator
      .registerFactory<LegalAndInfoViewModel>(() => LegalAndInfoViewModel());
  serviceLocator.registerFactory<SettingsViewModel>(() => SettingsViewModel());
  serviceLocator
      .registerFactory<VenueScannerViewModel>(() => VenueScannerViewModel());
}
