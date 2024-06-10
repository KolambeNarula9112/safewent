class UserVehicleRequest {
  final bool status;
  final String message;
  final List<UserVehicle> data;

  const UserVehicleRequest({
    required this.status,
    required this.message,
    required this.data,
  });

  factory UserVehicleRequest.fromJSON({required Map<String, dynamic> json}) {
    List<UserVehicle> products = [];
    if (json.containsKey('data')) {
      json['data'].forEach((prod) {
        UserVehicle userVehicle = UserVehicle.fromJSON(json: prod);
        print('User Vehicle: $userVehicle');
        products.add(userVehicle);
      });
    }

    return UserVehicleRequest(
      status: json.containsKey('status')
          ? json['status'].toString().toLowerCase() == "success" ||
                  json['status'].toString().toLowerCase() == "true"
              ? true
              : false
          : false,
      message: json.containsKey('message') ? json['message'] ?? 'NULL' : 'NULL',
      data: products,
    );
  }
}

class UserVehicle {
  final String id;
  final String userid;
  final String vehicleTypeId;
  final String vehicleBrandId;
  final String vehicleModelId;
  final String registrationNumber;
  final String qrcodeId;
  final String trackerId;
  final String createdBy;
  final DateTime createdAt;
  final int v;

  const UserVehicle({
    required this.id,
    required this.userid,
    required this.vehicleTypeId,
    required this.vehicleBrandId,
    required this.vehicleModelId,
    required this.registrationNumber,
    required this.qrcodeId,
    required this.trackerId,
    required this.createdBy,
    required this.createdAt,
    required this.v,
  });

  factory UserVehicle.fromJSON({required Map<String, dynamic> json}) {
    return UserVehicle(
      id: json.containsKey('_id') ? json['_id'] ?? "NULL" : "NULL",
      userid: json.containsKey('userid') ? json['userid'] ?? "NULL" : "NULL",
      vehicleTypeId: json.containsKey('vehicleTypeId')
          ? json['vehicleTypeId'] ?? "NULL"
          : "NULL",
      vehicleBrandId: json.containsKey('vehicleBrandId')
          ? json['vehicleBrandId'].toString()
          : "NULL",
      vehicleModelId: json.containsKey('vehicleModelId')
          ? json['vehicleModelId'].toString()
          : "NULL",
      registrationNumber: json.containsKey('registrationNumber')
          ? json['registrationNumber'].toString()
          : "NULL",
      qrcodeId:
          json.containsKey('qrcodeId') ? json['qrcodeId'].toString() : "NULL",
      trackerId:
          json.containsKey('trackerId') ? json['trackerId'].toString() : "NULL",
      createdBy:
          json.containsKey('createdBy') ? json['createdBy'] ?? "NULL" : "NULL",
      createdAt: json.containsKey('createdAt')
          ? json['createdAt'] != null
              ? DateTime.parse(json['createdAt'])
              : DateTime(0)
          : DateTime(0),
      v: json.containsKey('__v') ? json['__v'] ?? 0 : 0,
    );
  }
}
