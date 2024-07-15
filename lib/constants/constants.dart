import '../main.dart';

enum Blood {
  all,
  aPositive,
  aNegative,
  bPositive,
  bNegative,
  oPositive,
  oNegative,
  abPositive,
  abNegative
}

class Constants {
  static const String baseURL = 'http://safewent.com:8000/';
  static const String baseMediaURL = 'http://safewent.com:8000/api/fetchmedia/';

  static const String name = "name";

  static const List<String> bloodTypes = [
    'ALL',
    'A+',
    'A-',
    'B+',
    'B-',
    'O+',
    'O-',
    'AB+',
    'AB-'
  ];

  static String nameVal = '';
  static String emailVal = '';
  static String profilePicVal = '';
  static String tokenVal = '';
  static String phoneVal = '';
  static String cityVal = '';
  static String zipyVal = '';
  static String countryCodeVal = '';
  static String bloodGroupVal = 'Select Blood Group';
  static String userIDVal = '';
  static int itemsInCart = 0;
  static String showDetails = "true";
  static String fcmToken='';

  static const String email = "email";
  static const String profilePic = "profilePic";
  static const String token = "token";
  static const String phone = "phone";
  static const String countryCode = "countryCode";
  static const String bloodGroup = "bloodGroup";
  static const String userID = "userID";

  static void show() {
    print('name: $nameVal');
    print('email: $emailVal');
    print('profilePic : $profilePicVal');
    print('cityVal : $cityVal');
    print('zipyVal : $zipyVal');
    print('token: $tokenVal');
    print('phone: $phoneVal');
    print('countryCode: $countryCodeVal');
    print('bloodGroup : $bloodGroupVal');
    print('userID : $userIDVal');
    print(("showDetails:$showDetails"));
    print("FCMToken:$fcmToken");
  }
}
