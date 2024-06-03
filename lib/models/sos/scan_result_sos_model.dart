class ScanResultSOSModel {
  final String status;
  final VehicleDetailsModel vehicle;
  final UserDetailsModel user;

  const ScanResultSOSModel(
      {required this.status, required this.vehicle, required this.user});

  factory ScanResultSOSModel.fromJSON({required Map<String, dynamic> json}) {
    VehicleDetailsModel vehicleDetailsModel =
        VehicleDetailsModel.fromJSON(json: {});
    UserDetailsModel userDetailsModel = UserDetailsModel.fromJSON(json: {});

    if (json.containsKey('data') && json['data'] != null) {
      if (json['data'].containsKey('vehical') &&
          json['data']['vehical'] != null) {
        vehicleDetailsModel =
            VehicleDetailsModel.fromJSON(json: json['data']['vehical']);
      }

      if (json['data'].containsKey('user') && json['data']['user'] != null) {
        userDetailsModel =
            UserDetailsModel.fromJSON(json: json['data']['user']);
      }
    }

    return ScanResultSOSModel(
      status: json.containsKey('status') ? json['status'] ?? 'NULL' : 'NULL',
      vehicle: vehicleDetailsModel,
      user: userDetailsModel,
    );
  }
}

// 1684920646982_1
class VehicleDetailsModel {
  final String id;
  final String userid;
  final String vehicleTypeId;
  final String vehicleBrandId;
  final String vehicleModelId;
  final String registrationNumber;
  final String createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String qrcodeId;

  const VehicleDetailsModel({
    required this.id,
    required this.userid,
    required this.vehicleTypeId,
    required this.vehicleBrandId,
    required this.vehicleModelId,
    required this.registrationNumber,
    required this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    required this.qrcodeId,
  });

  factory VehicleDetailsModel.fromJSON({required Map<String, dynamic> json}) {
    return VehicleDetailsModel(
      id: json.containsKey('id') ? json['id'] ?? 'NULL' : 'NULL',
      userid: json.containsKey('userid') ? json['userid'] ?? 'NULL' : 'NULL',
      vehicleTypeId: json.containsKey('vehicleTypeId')
          ? json['vehicleTypeId'] ?? 'NULL'
          : 'NULL',
      vehicleBrandId: json.containsKey('vehicleBrandId')
          ? json['vehicleBrandId'] ?? 'NULL'
          : 'NULL',
      vehicleModelId: json.containsKey('vehicleModelId')
          ? json['vehicleModelId'] ?? 'NULL'
          : 'NULL',
      registrationNumber: json.containsKey('registrationNumber')
          ? json['registrationNumber'] ?? 'NULL'
          : 'NULL',
      createdBy:
          json.containsKey('createdBy') ? json['createdBy'] ?? 'NULL' : 'NULL',
      createdAt: json.containsKey('createdAt')
          ? DateTime.tryParse(json['createdAt']) ?? DateTime(2000)
          : DateTime(2000),
      updatedAt: json.containsKey('updatedAt')
          ? DateTime.tryParse(json['updatedAt']) ?? DateTime(2000)
          : DateTime(2000),
      qrcodeId:
          json.containsKey('qrcodeId') ? json['qrcodeId'] ?? 'NULL' : 'NULL',
    );
  }
}

class UserDetailsModel {
  final String countryCode;
  final String isContactVerfied;
  final String isEmailVerified;
  final String id;
  final String name;
  final String email;
  final String phone;
  final DateTime createdAt;
  final DateTime updatedAt;

  const UserDetailsModel({
    required this.countryCode,
    required this.isContactVerfied,
    required this.isEmailVerified,
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.createdAt,
    required this.updatedAt,
  });

  factory UserDetailsModel.fromJSON({required Map<String, dynamic> json}) {
    return UserDetailsModel(
      countryCode: json.containsKey('countryCode')
          ? json['countryCode'] ?? 'NULL'
          : 'NULL',
      isContactVerfied: json.containsKey('isContactVerfied')
          ? json['isContactVerfied'] ?? 'NULL'
          : 'NULL',
      isEmailVerified: json.containsKey('isEmailVerified')
          ? json['isEmailVerified'] ?? 'NULL'
          : 'NULL',
      id: json.containsKey('_id') ? json['_id'] ?? 'NULL' : 'NULL',
      name: json.containsKey("name") && json["name"] != null
          ? json["name"]
          : "NA",
      email: json.containsKey('email') ? json['email'] ?? 'NULL' : 'NULL',
      phone: json.containsKey('phone') ? json['phone'] ?? 'NULL' : 'NULL',
      createdAt: json.containsKey('createdAt')
          ? DateTime.tryParse(json['createdAt']) ?? DateTime(2000)
          : DateTime(2000),
      updatedAt: json.containsKey('updatedAt')
          ? DateTime.tryParse(json['updatedAt']) ?? DateTime(2000)
          : DateTime(2000),
    );
  }
}
