import 'dart:async';

import 'package:base_flutter/data/network/api/web_impl.dart';
import 'package:base_flutter/helpers/mixin/auth_mixin.dart';
import 'package:base_flutter/helpers/service_locator.dart';
import 'package:flutter/material.dart';
import '../data/models/user_check_in_out/user_check_in_out_request.dart';
import '../data/network/api_response.dart';
import 'base_navigator.dart'; // import BaseNavigator

abstract class BaseViewModel<N extends BaseNavigator> extends ChangeNotifier
    with AuthMixin {
  final webApi = serviceLocator<WebApiImpl>();

  bool _showLoading = false;

  bool get showLoading => _showLoading;

  late N _navigator;

  N getNavigator() => _navigator;

  void setNavigator(N navigator) {
    _navigator = navigator;
  }

  set showLoading(bool value) {
    _showLoading = value;
    notifyListeners();
  }

  ApiResponse<String> userCheckInOutResponse = ApiResponse.stopped();
  ApiResponse<String> logoutResponse = ApiResponse.stopped();

  Future<void> callUserCheckInOut([String? venueId, int? checkInOut]) async {
    _setCheckInOutResponse(ApiResponse.loading());
    notifyListeners();
    webApi
        .userCheckInOut(
            UserCheckInOutRequest(venueId: venueId, type: checkInOut))
        .then((value) => onCheckInOutSuccess(value))
        .onError((error, stackTrace) => onError(error.toString()));
  }

  _setCheckInOutResponse(ApiResponse<String> response) {
    userCheckInOutResponse = response;
    notifyListeners();
  }

  onCheckInOutSuccess(String response) async {
    _setCheckInOutResponse(ApiResponse.completed(response));
  }

  // Logout API with loading
  Future<void> callLogoutApi() async {
    _setLogoutResponse(ApiResponse.loading());
    webApi
        .logout()
        .then((value) => onLogoutSuccess(value))
        .onError((error, stackTrace) => onError(error.toString()));
  }

  _setLogoutResponse(ApiResponse<String> response) {
    userCheckInOutResponse = response;
    notifyListeners();
  }

  onLogoutSuccess(String response) async {
    _setLogoutResponse(ApiResponse.completed(response));
    getNavigator().navigateToLogin(response);
  }

  onError(String message) {
    _setCheckInOutResponse(ApiResponse.error(message));
    _setLogoutResponse(ApiResponse.error(message));
    getNavigator().onError(message);
  }
}
