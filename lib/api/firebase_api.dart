import 'package:firebase_messaging/firebase_messaging.dart';

class FirebaseApi {
  //create instance of firebase messaging

  final _firebaseMessaging = FirebaseMessaging.instance;
  // function to initilaize notifications
  Future<void> initNotifications() async {
  // request permissions from user
  await _firebaseMessaging.requestPermission();
  // fetch the FCM token for this device
  final FCMToken= await _firebaseMessaging.getToken();
  //print the token (send to server)
  print("Tokenfcm:$FCMToken");
  }
  // function to handle received messages
  //function to initialize foreground and background settings
}
