import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/models/otp_verify/otp_verify_response.dart';

mixin AuthMixin {

  static const String USER = "user";
  static const String TOKEN = "access_token";
  static const String AWS_DATA = "aws_data";


  Future<void> saveAuthToken(String authToken) async {
    var prefs = await SharedPreferences.getInstance();
    prefs.setString(TOKEN, authToken);
  }


  Future<void> clearToken() async {
    var prefs = await SharedPreferences.getInstance();
    prefs.setString(TOKEN, "");
  }

  Future<String?> getAuthToken() async {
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
}