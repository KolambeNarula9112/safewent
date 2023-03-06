class BloodRequests{
  final bool status;
  final String message;
  final List<BloodRequest> data;

  const BloodRequests({
    required this.status,
    required this.message,
    required this.data,
  });
  
  factory BloodRequests.fromJSON({ required Map<String,dynamic> json}){
    List<BloodRequest> bloodRequests = [];
    if (json.containsKey('data')){
      json['data'].forEach((bloodRequest){
        bloodRequests.add(BloodRequest.fromJSON(json: bloodRequest));
      });
    }

    return BloodRequests(
      status: json.containsKey('status')
          ? json['status'] ?? false
          : false,
      message: json.containsKey('message')
          ? json['message'] ?? 'NULL'
          : 'NULL',
      data: bloodRequests,
    );
  }
}

class BloodRequest{

  final String id;
  final String bloodGroup;
  final String message;
  final String locationLatitude;
  final String locationLongitude;
  final String createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int v;
  final UserInfo user;
  
  const BloodRequest({
    required this.id,
    required this.bloodGroup,
    required this.message,
    required this.locationLatitude,
    required this.locationLongitude,
    required this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
    required this.user,
  });
  
  factory BloodRequest.fromJSON({required Map<String, dynamic> json}){
    return BloodRequest(
      id: json.containsKey('_id')
          ? json['_id'] ?? "NULL"
          : "NULL",
      bloodGroup: json.containsKey('bloodGroup')
          ? json['bloodGroup'] ?? "NULL"
          : "NULL",
      message: json.containsKey('message')
          ? json['message'] ?? "NULL"
          : "NULL",
      locationLatitude: json.containsKey('locationLatitude')
          ? json['locationLatitude'] ?? "NULL"
          : "NULL",
      locationLongitude: json.containsKey('locationLongitude')
          ? json['locationLongitude'] ?? "NULL"
          : "NULL",
      createdBy: json.containsKey('createdBy')
          ? json['createdBy'] ?? "NULL"
          : "NULL",
      createdAt: json.containsKey('createdAt')
          ? json['createdAt'] != null ? DateTime.parse(json['createdAt']) : DateTime(0)
          : DateTime(0),
      updatedAt:  json.containsKey('createdAt')
          ? json['createdAt'] != null ? DateTime.parse(json['createdAt']) : DateTime(0)
          : DateTime(0),
      v: json.containsKey('__v')
          ? json['__v'] ?? 0
          : 0,
      user: json.containsKey('user')
          ? UserInfo.fromJSON(json: json['user'][0])
          :UserInfo(name: 'NULL', countryCode: 'NULL', phone: 'NULL'),
    );
  }
}

class UserInfo {
  final String name;
  final String countryCode;
  final String phone;

  UserInfo({
    required this.name,
    required this.countryCode,
    required this.phone,
  });

  factory UserInfo.fromJSON({required Map<String, dynamic> json}){
    return UserInfo(
      name: json.containsKey('name')
          ? json['name']??'NULL'
          : 'NULL',
      countryCode: json.containsKey('countryCode')
          ? json['countryCode']??'NULL'
          : 'NULL',
      phone: json.containsKey('phone')
          ? json['phone']??'NULL'
          : 'NULL',
    );
  }
}