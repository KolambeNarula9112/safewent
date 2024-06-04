class ScanResultSOSModel {
  final String status;
  final VehicleDetailsModel vehicle;
  final UserDetailsModel user;

  const ScanResultSOSModel({
    required this.status,
    required this.vehicle,
    required this.user,
  });

  factory ScanResultSOSModel.fromJSON({required Map<String, dynamic> json}) {
    print("JSON Data: $json");

    VehicleDetailsModel vehicleDetailsModel = VehicleDetailsModel.fromJSON(json: {});
    UserDetailsModel userDetailsModel = UserDetailsModel.fromJSON(json: {});

    if (json.containsKey('body') && json['body'] != null) {
      if (json['body'].containsKey('data') && json['body']['data'] != null) {
        print("Data found");
        if (json['body']['data'].containsKey('vehicle') && json['body']['data']['vehicle'] != null) {
          print("Vehicle details found");
          vehicleDetailsModel = VehicleDetailsModel.fromJSON(json: json['body']['data']['vehicle']);
        } else {
          print("No vehicle details found");
        }

        if (json['body']['data'].containsKey('user') && json['body']['data']['user'] != null) {
          print("User details found");
          userDetailsModel = UserDetailsModel.fromJSON(json: json['body']['data']['user']);
        } else {
          print("No user details found or user is null");
        }
      } else {
        print("No data found in JSON");
      }
    } else {
      print("No data found in JSON");
    }

    return ScanResultSOSModel(
      status: json.containsKey('status') ? json['status'] ?? 'NULL' : 'NULL',
      vehicle: vehicleDetailsModel,
      user: userDetailsModel,
    );
  }
}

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
  print("Vehicle JSON Data: $json");

  if (json.isNotEmpty) {
    return VehicleDetailsModel(
      id: json['_id'] ?? 'NULL',
      userid: json['userid'] ?? 'NULL',
      vehicleTypeId: json['vehicleTypeId'] ?? 'NULL',
      vehicleBrandId: json['vehicleBrandId'] ?? 'NULL',
      vehicleModelId: json['vehicleModelId'] ?? 'NULL',
      registrationNumber: json['registrationNumber'] ?? 'NULL',
      createdBy: json['createdBy'] ?? 'NULL',
      createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime(2000),
      updatedAt: DateTime.tryParse(json['updatedAt'] ?? '') ?? DateTime(2000),
      qrcodeId: json['qrcodeId'] ?? 'NULL',
    );
  } else {
    print("No vehicle details found in JSON");
    return VehicleDetailsModel(
      id: json['_id'] ?? 'NULL',
      userid: json['userid'] ?? 'NULL',
      vehicleTypeId: json['vehicleTypeId'] ?? 'NULL',
      vehicleBrandId: json['vehicleBrandId'] ?? 'NULL',
      vehicleModelId: json['vehicleModelId'] ?? 'NULL',
      registrationNumber: json['registrationNumber'] ?? 'NULL',
      createdBy: json['createdBy'] ?? 'NULL',
      createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime(2000),
      updatedAt: DateTime.tryParse(json['updatedAt'] ?? '') ?? DateTime(2000),
      qrcodeId: json['qrcodeId'] ?? 'NULL',
    );
  }
}}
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
    print("User JSON Data: $json");

    return UserDetailsModel(
      countryCode: json['countryCode'] ?? 'NULL',
      isContactVerfied: json['isContactVerfied'] ?? 'NULL',
      isEmailVerified: json['isEmailVerified'] ?? 'NULL',
      id: json['_id'] ?? 'NULL',
      name: json['name'] ?? 'NULL', 
      email: json['email'] ?? 'NULL',
      phone: json['phone'] ?? 'NULL',
      createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime(2000),
      updatedAt: DateTime.tryParse(json['updatedAt'] ?? '') ?? DateTime(2000),
    );
  }
}