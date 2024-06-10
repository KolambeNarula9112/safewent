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
    List<VehicleBrand> vehicleTypes = [];
    if (json.containsKey('data')) {
      json['data'].forEach((vt) {
        VehicleBrand vehicleBrand = VehicleBrand.fromJSON(json: vt);
        // print('Vehicle Brand Name: ${vehicleBrand.name}');
        //  print('Vehicle Brand Name: ${vehicleBrand.vehicleTypeId}');
        vehicleTypes.add(vehicleBrand);
      });
    }

    bool status = false;
    String message = (json['message'] ?? 'NULL').toString();
    if (json.containsKey('status')) {
      status = json['status'].toString().toLowerCase() == "success" ||
          json['status'].toString().toLowerCase() == "true";
      if (json.containsKey('message')) {
        message = json['message'] ?? 'NULL';
      }
    }

    return VehicleBrandRequest(
      status: status,
      message: message,
      data: vehicleTypes,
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
    // print('Parsing VehicleBrand JSON...');
    // print('JSON data: $json');


    return VehicleBrand(
      id: json.containsKey('_id') ? json['_id']?.toString() ?? "NULL" : "NULL",
      name: json.containsKey('name')
          ? json['name']?.toString() ?? "NULL"
          : "NULL",
      vehicleTypeId: json.containsKey('vehicleTypeId')
          ? json['vehicleTypeId']?.toString() ?? "NULL"
          : "NULL",
      createdBy: json.containsKey('createdBy')
          ? json['createdBy']?.toString() ?? "NULL"
          : "NULL",
      createdAt: json.containsKey('createdAt')
          ? json['createdAt'] != null
              ? DateTime.parse(json['createdAt']?.toString() ?? "")
              : DateTime(0)
          : DateTime(0),
      v: json.containsKey('__v') ? json['__v']?.toInt() ?? 0 : 0,
    );
  }
}
