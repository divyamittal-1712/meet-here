import 'package:base_flutter/data/models/account_status/account_status_request.dart';
import 'package:base_flutter/data/models/notification/notification_request.dart';
import 'package:base_flutter/data/network/api_response.dart';
import 'package:base_flutter/ui/settings/navigator/settings_navigator.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../base/base_view_model.dart';

class SettingsViewModel extends BaseViewModel<SettingsNavigator> {
  static const String _kNotificationPrefKey = 'notification_enabled';

  ApiResponse<String> deactivateResponse = ApiResponse.stopped();
  ApiResponse<String> notificationToggleResponse = ApiResponse.stopped();

  bool _isNotificationEnabled = false;
  bool get isNotificationEnabled => _isNotificationEnabled;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  /// 🔁 Used by the Switch to reflect state changes
  void setNotificationEnabled(bool value) {
    _isNotificationEnabled = value;
    notifyListeners();
    _saveNotificationToLocal(value);
  }
  void updateNotificationState(bool value) {
    _isNotificationEnabled = value;
    notifyListeners();
    _saveNotificationToLocal(value);
  }

  /// 🛑 Deactivate / Delete Account API
  Future<void> callDeactivateAccountApi({required int type}) async {
    _setDeactivateResponse(ApiResponse.loading());

    try {
      final result = await webApi.deactivateAccount(
        AccountStatusRequest(type: type),
      );
      onDeactivateSuccess(result);
    } catch (error) {
      onDeactivateError(error.toString());
    }
  }

  void _setDeactivateResponse(ApiResponse<String> response) {
    deactivateResponse = response;
    notifyListeners();
  }

  void onDeactivateSuccess(String message) {
    _setDeactivateResponse(ApiResponse.completed(message));
  }

  void onDeactivateError(String errorMessage) {
    _isLoading = false;
    _setDeactivateResponse(ApiResponse.error(errorMessage));
    getNavigator().onError(errorMessage);
  }

  /// 🔁 Toggle Notification Switch API
  Future<void> callNotificationToggleApi() async {
    _setNotificationToggleResponse(ApiResponse.loading());

    try {
      final result = await webApi.notificationRequest(NotificationRequest());


      // Update local state after successful toggle
      // setNotificationEnabled(!_isNotificationEnabled);

      onNotificationToggleSuccess("Notification toggled successfully");
    } catch (error) {
      print("API call failed: $error");
      onNotificationToggleError(error.toString());
    }
  }

  void _setNotificationToggleResponse(ApiResponse<String> response) {
    notificationToggleResponse = response;
    notifyListeners();
  }

  void onNotificationToggleSuccess(String message) {
    _setNotificationToggleResponse(ApiResponse.completed(message));
  }

  void onNotificationToggleError(String errorMessage) {
    _isLoading = false;
    _setNotificationToggleResponse(ApiResponse.error(errorMessage));
    getNavigator().onError(errorMessage);
  }

  /// 🧠 Save state to SharedPreferences
  Future<void> _saveNotificationToLocal(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kNotificationPrefKey, value);
  }

  /// 🧠 Load state from SharedPreferences
  Future<void> getNotificationStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final savedValue = prefs.getBool(_kNotificationPrefKey) ?? false;
    _isNotificationEnabled = savedValue;
    notifyListeners();
  }
}
