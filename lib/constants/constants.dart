enum Blood {all, aPositive, aNegative, bPositive, bNegative, oPositive, oNegative, abPositive, abNegative}

class Constants{

  static const String baseURL = 'http://13.232.228.20:8000/';
  // static const String baseURl = 'safewent.com';

  // static const String baseURL = 'http://192.168.1.12:8000/';

  static const String imgBaseURL = 'api/fetchmedia/';

  static const List<String> bloodTypes = ['ALL','A+','A-','B+','B-','O+','O-','AB+','AB-'];

  static String phone = '0000000000';

  static String countryCode = '91';

  static String name = 'Guest';

  static String bloodGroup = 'A+';

  static String email = 'abc@xyz.com';

  static String profilePic = '';

  static String token = '';

  static String userID = '';

  static void show(){
    print('name: $name');
    print('email: $email');
    print('profilePic : $profilePic');
    print('token: $token');
    print('phone: $phone');
    print('countryCode: $countryCode');
    print('bloodGroup : $bloodGroup');
  }

}