import 'dart:convert';

import 'package:softwent/models/user_contacts_model.dart';
import 'dart:convert' as convert;

class SOSDetailsModel {
  final bool status;
  final String message;
  final SOSData data;

  const SOSDetailsModel({
    required this.status,
    required this.message,
    required this.data,
  });

  factory SOSDetailsModel.fromJSON({required Map<String, dynamic> json}) {
    print('Parsing SOSDetailsModel...');
    print('JSON in sos: $json');

    bool status = json['body']['status'] ?? false;
    String message = json['body']['message'] ?? 'NULL';
    SOSData data;

    print('Status: $status');
    print('Message: $message');

    if (json['body']['data'] != null) {
      data = SOSData.fromJSON(json: json['body']['data']);
      print('Data: $data');
    } else {
      data = SOSData.fromJSON(json: {});
      print('Data: $data');
    }

    return SOSDetailsModel(
      status: status,
      message: message,
      data: data,
    );
  }
}

class SOSData {
  final String id;
  final String userid;
  final String messageText;
  final List<SOSContact> contacts;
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

  factory SOSData.fromJSON({required Map<String, dynamic> json}) {
    print('Parsing SOSData...');
    print('JSON in sos: $json');

    List<SOSContact> cts = <SOSContact>[];

    if (json['contacts'] is String && json['contacts'] != "[]") {
      json['contacts'] = jsonDecode(json['contacts']);
    }

    if (json.containsKey('contacts') &&
        json['contacts'] is List &&
        json['contacts'] != null &&
        json['contacts'].length > 0) {
      for (var c in json['contacts']) {
        cts.add(SOSContact(
          name: c.containsKey('name') ? c['name'] ?? '' : '',
          phone: c.containsKey('phone') ? c['phone'] ?? '' : '',
        ));
      }
    }

    print('Contacts: $cts');

    return SOSData(
      id: json.containsKey('_id') ? json['_id'] ?? '' : '',
      userid: json.containsKey('userid') ? json['userid'] ?? '' : '',
      messageText:
          json.containsKey('messageText') ? json['messageText'] ?? '' : '',
      contacts: cts,
      createdBy: json.containsKey('createdBy') ? json['createdBy'] ?? '' : '',
      createdAt: json.containsKey('createdAt')
          ? json['createdAt'] != null
              ? DateTime.tryParse(json['createdAt']) ?? DateTime(0)
              : DateTime(0)
          : DateTime(0),
      updatedAt: json.containsKey('updatedAt')
          ? json['updatedAt'] != null
              ? DateTime.tryParse(json['updatedAt']) ?? DateTime(0)
              : DateTime(0)
          : DateTime(0),
    );
  }
}

class SOSContact {
  final String name;
  final String phone;

  const SOSContact({required this.name, required this.phone});
}