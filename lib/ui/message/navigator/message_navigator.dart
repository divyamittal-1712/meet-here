import 'package:base_flutter/base/base_navigator.dart';

abstract class MessageNavigator implements BaseNavigator{
  void onError(String message);
  void showSuccess(String message);
}