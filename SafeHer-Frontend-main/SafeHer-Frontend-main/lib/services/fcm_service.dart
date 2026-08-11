import 'dart:convert';
import 'package:http/http.dart' as http;

const String _backendUrl = "https://safeher-backend-ywcs.onrender.com";

/// Registers the FCM token with the backend so guardians can receive push notifications.
Future<void> registerFcmToken(String uid, String fcmToken) async {
  try {
    final response = await http.post(
      Uri.parse("$_backendUrl/api/fcm/register"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"uid": uid, "fcm_token": fcmToken}),
    );
    if (response.statusCode == 200) {
      print("FCM token registered successfully");
    } else {
      print("FCM token registration failed: ${response.body}");
    }
  } catch (e) {
    print("FCM token registration error: $e");
  }
}
