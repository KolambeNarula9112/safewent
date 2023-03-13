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
    if (json.containsKey('data')) {
      json['data'].forEach((prod) {
        products.add(VehicleType.fromJSON(json: prod));
      });
    }

    return VehicleTypeRequest(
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
