import 'dart:convert' as convert;

class OTPVerifyModel {
  final String status;
  final String message;
  final String token;
  final OTPVerifyData data;

  OTPVerifyModel({
    required this.status,
    required this.message,
    required this.token,
    required this.data,
  });

  factory OTPVerifyModel.fromJSON({required Map<String, dynamic> json}) {
    // print('OTPVerifyModel ${json['data'].runtimeType}');
    return OTPVerifyModel(
      status: json.containsKey('status') ? json['status'] ?? 'NULL' : 'NULL',
      message: json.containsKey('message') ? json['message'] ?? 'NULL' : 'NULL',
      token: json.containsKey('token') ? json['token'] ?? 'NULL' : 'NULL',
      data: json.containsKey('data')
          ? OTPVerifyData.fromJSON(json: json['data'])
          : OTPVerifyData.fromJSON(json: {}),
    );
  }
}

class OTPVerifyData {
  final String name;
  final String email;
  final String countryCode;
  final String phone;
  final String usertype;
  final String profilePic;
  final String isContactVerfied;
  final String isEmailVerified;
  final String id;
  final String bloodGroup;

  OTPVerifyData(
      {required this.name,
      required this.email,
      required this.countryCode,
      required this.phone,
      required this.usertype,
      required this.profilePic,
      required this.isContactVerfied,
      required this.isEmailVerified,
      required this.id,
      required this.bloodGroup});

  factory OTPVerifyData.fromJSON({required Map<String, dynamic> json}) {
    // print('OTP VERIFY DATA: $json');
    return OTPVerifyData(
      name: json.containsKey('name') ? json['name'] ?? '' : 'NULL',
      email: json.containsKey('email') ? json['email'] ?? '' : 'NULL',
      countryCode:
          json.containsKey('countryCode') ? json['countryCode'] ?? '' : 'NULL',
      phone: json.containsKey('phone') ? json['phone'] ?? '' : 'NULL',
      usertype: json.containsKey('usertype') ? json['usertype'] ?? '' : 'NULL',
      profilePic:
          json.containsKey('profilePhoto') ? json['profilePhoto'] ?? '' : 'NULL',
      isContactVerfied: json.containsKey('isContactVerfied')
          ? json['isContactVerfied'] ?? ''
          : 'NULL',
      isEmailVerified: json.containsKey('isEmailVerified')
          ? json['isEmailVerified'] ?? ''
          : 'NULL',
      id: json.containsKey('_id') ? json['_id'] ?? '' : 'NULL',
      bloodGroup:
          json.containsKey('bloodGroup') ? json['bloodGroup'] ?? '' : 'NULL',
    );
  }
}
