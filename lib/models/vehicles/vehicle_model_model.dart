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
    // Debugprint('1234  JSON data: $json');
    if (json['body'].containsKey('data')) {
      // print('Parsing VehicleTypeRequest JSON...');
      // print('JSON data: $json');

      json['body']['data'].forEach((prod) {
        VehicleModel vehicleModel = VehicleModel.fromJSON(json: prod);
        // print('Vehicle Type Name: ${vehicleModel.name}');
        // print('Vehicle Type ID: ${vehicleModel.id}');
        products.add(vehicleModel);
      });
    } else {
      print('No data available in VehicleTypeRequest');
    }

    bool status = false;
    String message = (json['body']['message'] ?? 'NULL').toString();
    if (json.containsKey('status')) {
      status = json['body']['status'].toString().toLowerCase() == "success" ||
          json['status'].toString().toLowerCase() == "true";
      if (json.containsKey('message')) {
        message = json['message'] ?? 'NULL';
      }
    }

    print('VehicleTypeRequest status: $status');
    print('VehicleTypeRequest message: $message');

    return VehicleModelRequest(
      status: status,
      message: message,
      data: products,
    );
  }
}

//   factory VehicleModelRequest.fromJSON({required Map<String, dynamic> json}) {
//     List<VehicleModel> products = [];
//     print('1234  JSON data: $json');
//     if (json.containsKey('data')) {
//       json['data'].forEach((prod) {
//         products.add(VehicleModel.fromJSON(json: prod));
//       });
//     }

//     return VehicleModelRequest(
//       status: json.containsKey('status')
//           ? json['status'].toString().toLowerCase() == "success" ||
//                   json['status'].toString().toLowerCase() == "true"
//               ? true
//               : false
//           : false,
//       message: json.containsKey('message') ? json['message'] ?? 'NULL' : 'NULL',
//       data: products,
//     );
//   }
// }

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
