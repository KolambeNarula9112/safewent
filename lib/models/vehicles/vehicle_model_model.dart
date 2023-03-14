class VehicleModelRequest {
  final bool status;
  final String message;
  final List<VehicleModel> data;

  const VehicleModelRequest({
    required this.status,
    required this.message,
    required this.data,
  });

  factory VehicleModelRequest.fromJSON({required Map<String, dynamic> json}) {
    List<VehicleModel> products = [];
    if (json.containsKey('data')) {
      json['data'].forEach((prod) {
        products.add(VehicleModel.fromJSON(json: prod));
      });
    }

    return VehicleModelRequest(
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

class VehicleModel {
  final String id;
  final String name;
  final String vehicleTypeId;
  final String vehicleBrandId;
  final String createdBy;
  final DateTime createdAt;
  final int v;

  const VehicleModel({
    required this.id,
    required this.name,
    required this.vehicleTypeId,
    required this.vehicleBrandId,
    required this.createdBy,
    required this.createdAt,
    required this.v,
  });

  factory VehicleModel.fromJSON({required Map<String, dynamic> json}) {
    return VehicleModel(
      id: json.containsKey('_id') ? json['_id'] ?? "NULL" : "NULL",
      name: json.containsKey('name') ? json['name'] ?? "NULL" : "NULL",
      vehicleTypeId: json.containsKey('vehicleTypeId')
          ? json['vehicleTypeId'] ?? "NULL"
          : "NULL",
      vehicleBrandId: json.containsKey('vehicleBrandId')
          ? json['vehicleBrandId'].toString()
          : "NULL",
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
