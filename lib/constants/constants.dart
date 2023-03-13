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
  static const String imgBaseURL = 'api/fetchmedia/';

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

  static const String name = "name";
  static const String email = "email";
  static const String profilePic = "profilePic";
  static const String token = "token";
  static const String phone = "phone";
  static const String countryCode = "countryCode";
  static const String bloodGroup = "bloodGroup";
  static const String userID = "userID";

  static void show() {
    print('name: ${MyApp.name}');
    print('email: ${MyApp.email}');
    print('profilePic : ${MyApp.profilePic}');
    print('token: ${MyApp.token}');
    print('phone: ${MyApp.phone}');
    print('countryCode: ${MyApp.countryCode}');
    print('bloodGroup : ${MyApp.bloodGroup}');
  }
}
