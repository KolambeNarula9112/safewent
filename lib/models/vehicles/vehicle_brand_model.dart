class VehicleBrandRequest {
  final bool status;
  final String message;
  final List<VehicleBrand> data;

  const VehicleBrandRequest({
    required this.status,
    required this.message,
    required this.data,
  });

  factory VehicleBrandRequest.fromJSON({required Map<String, dynamic> json}) {
    List<VehicleBrand> products = [];
    if (json.containsKey('data')) {
      json['data'].forEach((prod) {
        products.add(VehicleBrand.fromJSON(json: prod));
      });
    }

    return VehicleBrandRequest(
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

class VehicleBrand {
  final String id;
  final String name;
  final String vehicleTypeId;
  final String createdBy;
  final DateTime createdAt;
  final int v;

  const VehicleBrand({
    required this.id,
    required this.name,
    required this.vehicleTypeId,
    required this.createdBy,
    required this.createdAt,
    required this.v,
  });

  factory VehicleBrand.fromJSON({required Map<String, dynamic> json}) {
    return VehicleBrand(
      id: json.containsKey('_id') ? json['_id'] ?? "NULL" : "NULL",
      name: json.containsKey('name') ? json['name'] ?? "NULL" : "NULL",
      vehicleTypeId: json.containsKey('vehicleTypeId')
          ? json['vehicleTypeId'] ?? "NULL"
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
