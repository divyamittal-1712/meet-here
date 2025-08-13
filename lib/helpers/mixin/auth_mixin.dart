import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/models/otp_verify/otp_verify_response.dart';

mixin AuthMixin {

  static const String USER = "user";
  static const String TOKEN = "access_token";
  static const String AWS_DATA = "aws_data";
  static const String COMPLETE_PROFILE = "complete_profile";
  static const String ONBOARDING = "onboarding";
  static const String MOBILE_NUMBER = "mobile_number";
  static const String PROFILE_IMAGE = "profile_image";


  Future<void> saveAuthToken(String authToken) async {
    var prefs = await SharedPreferences.getInstance();
    prefs.setString(TOKEN, authToken);
  }


  Future<void> clearToken() async {
    var prefs = await SharedPreferences.getInstance();
    prefs.setString(TOKEN, "");
  }

  static Future<String?> getAuthToken() async {
    var prefs = await SharedPreferences.getInstance();
    return prefs.getString(TOKEN);
  }

  Future<void> saveAWSData(Aws awsKeys) async {
    var prefs = await SharedPreferences.getInstance();
    prefs.setString(AWS_DATA, jsonEncode(awsKeys.toJson()));
  }

  static Future<Aws?> getAWSData() async {
    var prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(AWS_DATA);
    if (jsonString == null) return null;

    //  Cast to Map<String, dynamic> before using
    final Map<String, dynamic> json =
    jsonDecode(jsonString) as Map<String, dynamic>;

    return Aws.fromJson(json);
  }

  Future<void> saveCompleteProfile(bool isComplete) async {
    var prefs = await SharedPreferences.getInstance();
    prefs.setBool(COMPLETE_PROFILE, isComplete);
  }

  static Future<bool?> getCompeteProfile() async {
    var prefs = await SharedPreferences.getInstance();
    return prefs.getBool(COMPLETE_PROFILE);
  }

  Future<void> saveOnboarding(bool isBoarding) async {
    var prefs = await SharedPreferences.getInstance();
    prefs.setBool(ONBOARDING, isBoarding);
  }

  static Future<bool?> getOnboarding() async {
    var prefs = await SharedPreferences.getInstance();
    return prefs.getBool(ONBOARDING);
  }

  Future<void> saveMobileNumber(String mobileNumber) async {
    var prefs = await SharedPreferences.getInstance();
    prefs.setString(MOBILE_NUMBER, mobileNumber);
  }

  static Future<String?> getMobileNumber() async {
    var prefs = await SharedPreferences.getInstance();
    return prefs.getString(MOBILE_NUMBER);
  }
  Future<void> saveProfileImage(String profileImage) async {
    var prefs = await SharedPreferences.getInstance();
    prefs.setString(PROFILE_IMAGE, profileImage);
  }

  static Future<String?> getProfileImage() async {
    var prefs = await SharedPreferences.getInstance();
    return prefs.getString(PROFILE_IMAGE);
  }
}