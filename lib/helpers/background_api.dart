import 'dart:convert';

import 'package:base_flutter/helpers/mixin/auth_mixin.dart';
import 'package:base_flutter/helpers/service/notification.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../data/models/user_check_in_out/user_check_in_out_request.dart';
import '../data/network/api_end_points.dart';




// Adjust base URL / endpoints for your backend
const _baseUrl = 'https://your.api.example.com';

class UserPresenceApi {
  static Future<void> checkInOut({
    required String venueId,
    required int type, // 1 = check-in, 2 = check-out
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = await AuthMixin.getAuthToken();
      // final token = prefs.getString('auth_token') ?? '';
      // final url = Uri.parse('$_baseUrl/user/checkinout');
      var url = Uri.https(ApiEndPoints.baseUrl, "${ApiEndPoints.appUrl}app/check-in-out-venue");
      final resp = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          if (token != null) 'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'venue_id': venueId,
          'type': type, // 1 or 2
        }),
      );

      // Optional: log/handle non-200
      if (resp.statusCode < 200 || resp.statusCode >= 300) {
        // ignore or add retry queue
      }
    } catch (_) {
      // swallow in background, or enqueue for retry
    }
  }
}
