import 'package:softwent/models/user_contacts_model.dart';

class SOSDetailsModel{
  final bool status;
  final String message;
  final SOSData data;

  const SOSDetailsModel({required this.status, required this.message, required this.data});

  factory SOSDetailsModel.fromJSON({required Map<String, dynamic> json}){
    return SOSDetailsModel(
        status: json.containsKey('status')
        ? json['status']??'NULL'
        : 'NULL',
        message: json.containsKey('message')
        ? json['message']??'NULL'
        : 'NULL',
        data: json.containsKey('data')
            ? json['data']!= null ?SOSData.fromJSON(json: json['data']) : SOSData.fromJSON(json : {})
            : SOSData.fromJSON(json: {}),
    );
  }
}

class SOSData{
  final String id;
  final String userid;
  final String messageText;
  final UserContactsModel contacts;
  final String createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;

  const SOSData({
    required this.id,
    required this.userid,
    required this.messageText,
    required this.contacts,
    required this.createdBy,
    required this.createdAt,
    required this.updatedAt,
  });

  factory SOSData.fromJSON({required Map<String, dynamic> json}){
    return SOSData(
        id: json.containsKey('_id')
            ? json['_id']?? 'NULL'
            : 'NULL',
        userid: json.containsKey('userid')
            ? json['userid']?? 'NULL'
            : 'NULL'  ,
        messageText: json.containsKey('messageText')
            ? json['messageText']?? 'NULL'
            : 'NULL'  ,
        contacts: UserContactsModel.fromJSON(contacts: json['contacts']),
        createdBy: json.containsKey('createdBy')
            ? json['createdBy']?? 'NULL'
            : 'NULL',
        createdAt: json.containsKey('createdAt')
            ? json['createdAt'] != null ? DateTime.tryParse(json['createdAt'])??DateTime(0) : DateTime(0)
            : DateTime(0),
        updatedAt: json.containsKey('updatedAt')
            ? json['updatedAt'] != null ? DateTime.tryParse(json['updatedAt'])??DateTime(0) : DateTime(0)
            : DateTime(0),
    );
  }
}