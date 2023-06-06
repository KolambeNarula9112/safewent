class VehicleDocumentsModel{
  final bool status;
  final String message;
  final List<VehicleDocumentModel> data;

  const VehicleDocumentsModel({required this.status, required this.message, required this.data});

  factory VehicleDocumentsModel.fromJSON({required Map<String, dynamic> json}){
    List<VehicleDocumentModel> docs = <VehicleDocumentModel>[];
    if (json.containsKey('data') && json['data']!= null && json['data'].length > 0){
      for(var doc in json['data']){
        docs.add(VehicleDocumentModel.fromJSON(json: doc));
      }
    }
    return VehicleDocumentsModel(
      status: json.containsKey('status') ? json['status']??false : false,
      message: json.containsKey('message') ? json['message']??'NULL':'NULL',
      data: docs,
    );
  }
}

class VehicleDocumentModel{
  final String id;
  final String name;
  final String userVehicleId;
  final String documentType;
  final String documentNumber;
  final String frontImg;
  final String backImg;
  final String createdBy;
  final DateTime expiryDate;
  final DateTime createdAt;
  final DateTime updatedAt;

  const VehicleDocumentModel({
    required this.id,
    required this.name,
    required this.userVehicleId,
    required this.documentType,
    required this.documentNumber,
    required this.frontImg,
    required this.backImg,
    required this.createdBy,
    required this.expiryDate,
    required this.createdAt,
    required this.updatedAt,
});

  factory VehicleDocumentModel.fromJSON({required Map<String, dynamic> json}){
    return VehicleDocumentModel(
      id : json.containsKey('_id') ? json['_id'] ?? 'NULL' : 'NULL',
      name : json.containsKey('name') ? json['name'] ?? 'NULL' : 'NULL',
      userVehicleId : json.containsKey('userVehicleId') ? json['userVehicleId'] ?? 'NULL' : 'NULL',
      documentType : json.containsKey('documentType') ? json['documentType'] ?? 'NULL' : 'NULL',
      documentNumber : json.containsKey('documentNumber') ? json['documentNumber'] ?? 'NULL' : 'NULL',
      frontImg : json.containsKey('frontImg') ? json['frontImg'] ?? 'NULL' : 'NULL',
      backImg : json.containsKey('backImg') ? json['backImg'] ?? 'NULL' : 'NULL',
      createdBy : json.containsKey('createdBy') ? json['createdBy'] ?? 'NULL' : 'NULL',
      expiryDate : json.containsKey('expiryDate') ? DateTime.tryParse(json['expiryDate']) ?? DateTime(2000) : DateTime(2000),
      createdAt : json.containsKey('createdAt') ? DateTime.tryParse(json['createdAt']) ?? DateTime(2000) : DateTime(2000),
      updatedAt : json.containsKey('updatedAt') ? DateTime.tryParse(json['updatedAt']) ?? DateTime(2000) : DateTime(2000),
    );
  }
}

