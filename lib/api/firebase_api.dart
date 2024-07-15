import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FirebaseApi {
  // Create instance of firebase messaging
  final _firebaseMessaging = FirebaseMessaging.instance;

  // Function to initialize notifications
  Future<void> initNotifications() async {
    // Request permissions from user
    await _firebaseMessaging.requestPermission();

    // Fetch the FCM token for this device
    final FCMToken = await _firebaseMessaging.getToken();

    // Save the token to SharedPreferences
    if (FCMToken != null) {
      await saveTokenToSharedPreferences(FCMToken);
    }

    // Print the token (for debugging purposes)
    print("Tokenfcm:$FCMToken");

    // Initialize push notifications
    initPushNotifications();
  }

  // Function to handle received messages
  void handleMessage(RemoteMessage? message) {
    if (message == null) return;

    // Check the message type or data to determine the appropriate action
    if (message.data['type'] == 'sos_call') {
      // Navigate to the SOS Call screen or display a notification
      print("heyyyyyyyyyyyyyyyyyyyy");
    } else {
      // Handle other types of notifications
    }
  }

  // Function to initialize foreground and background settings
  Future<void> initPushNotifications() async {
    // Handle notification when the app is in the foreground
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      handleMessage(message);
    });

    // Handle notification when the app is in the background or terminated
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      handleMessage(message);
    });
  }

  // Save token to SharedPreferences
  Future<void> saveTokenToSharedPreferences(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('fcm_token', token);
     print("Token saved to SharedPreferences: $token");
  }
}
Future<String?> getTokenFromSharedPreferences() async {
  final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('fcm_token');
   print("Token retrieved from SharedPreferences: $token");
  return prefs.getString('fcm_token');
}