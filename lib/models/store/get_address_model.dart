class GetAddressModel {
  final String status;
  final String message;
  final List<GetAddressData> data;

  GetAddressModel({
    required this.status,
    required this.message,
    required this.data,
  });

  factory GetAddressModel.fromJSON({required Map<String, dynamic> json}) {
    List<GetAddressData> addressData = [];

    if (json['body'].containsKey('data')) {
      print('Data found in JSON in address');
      addressData = List.from(json['body']['data'])
          .map((e) => GetAddressData.fromJSON(json: e))
          .toList();
    } else {
      print('No data key in JSON in address');
    }

    var getAddressmodel = GetAddressModel(
      status: json.containsKey('status') ? json['status'] ?? 'false' : 'false',
      message: json.containsKey('message') ? json['message'] ?? 'NULL' : 'NULL',
      data: addressData,
    );
    print("Data: ${getAddressmodel.data}");

    print("ProductRequests model: $getAddressmodel");

    return getAddressmodel;
  }
}

class GetAddressData {
  final String id;
  final String userid;
  final String addressType;
  final String createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int v;
  final String addressName;
  final String city;
  final String mobilenumber;
  final String pincode;
  final String state;
  final String streetAdd;

  GetAddressData({
    required this.id,
    required this.userid,
    required this.addressType,
    required this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
    required this.addressName,
    required this.city,
    required this.mobilenumber,
    required this.pincode,
    required this.state,
    required this.streetAdd,
  });

  factory GetAddressData.fromJSON({required Map<String, dynamic> json}) {
    return GetAddressData(
      id: json.containsKey('_id') ? json['_id'] ?? 'NULL' : 'NULL',
      userid: json.containsKey('userid') ? json['userid'] ?? 'NULL' : 'NULL',
      addressType: json.containsKey('addressType') ? json['addressType'] ?? 'NULL' : 'NULL',
      createdBy: json.containsKey('createdBy') ? json['createdBy'] ?? 'NULL' : 'NULL',
      createdAt: json.containsKey('createdAt')
          ? DateTime.tryParse(json['createdAt']) ?? DateTime(0)
          : DateTime(0),
      updatedAt: json.containsKey('updatedAt')
          ? DateTime.tryParse(json['updatedAt']) ?? DateTime(0)
          : DateTime(0),
      v: json.containsKey('__v') ? json['__v'] ?? 0 : 0,
      addressName: json.containsKey('addressName') ? json['addressName'] ?? 'NULL' : 'NULL',
      city: json.containsKey('city') ? json['city'] ?? 'NULL' : 'NULL',
      mobilenumber: json.containsKey('mobilenumber') ? json['mobilenumber'] ?? 'NULL' : 'NULL',
      pincode: json.containsKey('pincode') ? json['pincode'] ?? 'NULL' : 'NULL',
      state: json.containsKey('state') ? json['state'] ?? 'NULL' : 'NULL',
      streetAdd: json.containsKey('streetAdd') ? json['streetAdd'] ?? 'NULL' : 'NULL',
    );
  }
}
