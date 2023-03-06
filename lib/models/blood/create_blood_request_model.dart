class CreateBloodRequestModel{
  final String status;
  final String message;
  final CreateBloodRequestData data;

  CreateBloodRequestModel({
    required this.status,
    required this.message,
    required this.data,
  });

  factory CreateBloodRequestModel.fromJSON({required Map<String, dynamic> json}){
    return CreateBloodRequestModel(
      status: json.containsKey('status')
          ? json['status']??'NULL'
          :'NULL',
      message: json.containsKey('message')
          ? json['message']??'NULL'
          : 'NULL',
      data: json.containsKey('data')
          ? CreateBloodRequestData.fromJSON(json: json['data'])
          : CreateBloodRequestData.fromJSON(json: {}),
    );
  }
}

class CreateBloodRequestData{
  final String bloodGroup;
  final String message;
  final String locationLatitude;
  final String locationLongitude;
  final String createdBy;
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int v;

  CreateBloodRequestData({
    required this.bloodGroup,
    required this.message,
    required this.locationLatitude,
    required this.locationLongitude,
    required this.createdBy,
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory CreateBloodRequestData.fromJSON({required Map<String, dynamic> json}){
    return CreateBloodRequestData(
      bloodGroup : json.containsKey('bloodGroup')
          ? json['bloodGroup']??'NULL'
          : 'NULL',
      message : json.containsKey('message')
          ? json['message']??'NULL'
          : 'NULL',
      locationLatitude : json.containsKey('locationLatitude')
          ? json['locationLatitude']??'NULL'
          : 'NULL',
      locationLongitude : json.containsKey('locationLongitude')
          ? json['locationLongitude']??'NULL'
          : 'NULL',
      createdBy : json.containsKey('createdBy')
          ? json['createdBy']??'NULL'
          : 'NULL',
      id : json.containsKey('_id')
          ? json['_id']??'NULL'
          : 'NULL',
      createdAt : json.containsKey('createdAt')
          ? json['createdAt'] != null ? DateTime.parse(json['createdAt']) : DateTime(0)
          : DateTime(0),
      updatedAt : json.containsKey('updatedAt')
          ? json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : DateTime(0)
          : DateTime(0),
      v : json.containsKey('__v')
          ? json['__v'] ?? 0
          : 0,
    );
  }
}