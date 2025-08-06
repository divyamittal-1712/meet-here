import 'package:base_flutter/base/base_navigator.dart';

abstract class CodeVerificationNavigator extends BaseNavigator{
  void navigateToPage(bool isCompete);
  void onOTPResent(String message);
}