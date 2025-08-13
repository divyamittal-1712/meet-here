
import 'package:base_flutter/base/base_navigator.dart';

abstract class ProfileNavigator implements BaseNavigator {
  void onLogoutSuccess(String message);
  void onImageUpdate(String message);
  // void navigateToLogin();
}
