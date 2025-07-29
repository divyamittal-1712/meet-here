
import 'package:base_flutter/data/network/api/web_impl.dart';
import 'package:base_flutter/data/network/http/http_service.dart';
import 'package:base_flutter/ui/complete_profile/complete_profile.dart';
import 'package:base_flutter/ui/complete_profile/vm/complete_profile_view_model.dart';
import 'package:base_flutter/ui/dashboard/vm/home_view_model.dart';
import 'package:base_flutter/ui/login/vm/login_view_model.dart';
import 'package:base_flutter/ui/profile/vm/profile_view_model.dart';
import 'package:get_it/get_it.dart';

final serviceLocator = GetIt.instance;

void setupServices() {
  serviceLocator.registerFactory(() => Http());
  serviceLocator.registerLazySingleton<WebApiImpl>(() => WebApiImpl());
  serviceLocator.registerFactory<LoginViewModel>(() => LoginViewModel());
  serviceLocator.registerFactory<CompleteProfileViewModel>(() => CompleteProfileViewModel());
  serviceLocator.registerFactory<HomeViewModel>(() => HomeViewModel());
  serviceLocator.registerFactory<ProfileViewModel>(() => ProfileViewModel());

}
