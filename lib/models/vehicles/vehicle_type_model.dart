class VehicleTypeRequest {
  final bool status;
  final String message;
  final List<VehicleType> data;

  const VehicleTypeRequest({
    required this.status,
    required this.message,
    required this.data,
  });

  factory VehicleTypeRequest.fromJSON({required Map<String, dynamic> json}) {
    List<VehicleType> products = [];
    // print('1234 chodo rukjao JSON data: $json');
    if (json['body'].containsKey('data')) {
      // print('Parsing VehicleTypeRequest JSON...');
      // print('JSON data: $json');

      json['body']['data'].forEach((prod) {
        VehicleType vehicleType = VehicleType.fromJSON(json: prod);
        // print('Vehicle Type Name: ${vehicleType.name}');
        // print('Vehicle Type ID: ${vehicleType.id}');
        products.add(vehicleType);
      });
    } else {
      print('No data available in VehicleTypeRequest');
    }

   bool status = false;
  String message = 'NULL';

  if (json.containsKey('status')) {
    status = json['status'].toString().toLowerCase() == "success" || json['status'].toString().toLowerCase() == "true";
    if (json.containsKey('message')) {
      message = json['message'];
    }
  } else if (json.containsKey('body') && json['body'].containsKey('status')) {
    status = json['body']['status'].toString().toLowerCase() == "success" || json['body']['status'].toString().toLowerCase() == "true";
    if (json['body'].containsKey('message')) {
      message = json['body']['message'];
    }
  }

    print('VehicleTypeRequest status: $status');
    print('VehicleTypeRequest message: $message');

    return VehicleTypeRequest(
      status: status,
      message: message,
      data: products,
    );
  }
}

class VehicleType {
  final String id;
  final String name;
  final String createdBy;
  final DateTime createdAt;
  final int v;

  const VehicleType({
    required this.id,
    required this.name,
    required this.createdBy,
    required this.createdAt,
    required this.v,
  });

  factory VehicleType.fromJSON({required Map<String, dynamic> json}) {
    // print('Parsing VehicleType JSON...');
    // print('JSON data: $json');

    return VehicleType(
      id: json.containsKey('_id') ? json['_id'] ?? "NULL" : "NULL",
      name: json.containsKey('name') ? json['name'] ?? "NULL" : "NULL",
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
