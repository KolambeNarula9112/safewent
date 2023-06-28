// import 'package:fast_contacts/fast_contacts.dart';

// class UserContactsModel {
//   final List<Contact> contact;

//   const UserContactsModel({required this.contact});

//   factory UserContactsModel.fromJSON({required List<dynamic> contacts}) {
//     List<UserContact> ct = [];
//     for (var element in contacts) {
//       ct.add(UserContact.fromJSON(json: element));
//     }
//     return UserContactsModel(contact: ct);
//   }
// }

// class UserContact {
//   final String name;
//   final String phone;

//   const UserContact({required this.name, required this.phone});

//   factory UserContact.fromJSON({required Map<String, dynamic> json}) {
//     return UserContact(
//       name: json.containsKey('name') ? json['name'] ?? 'NULL' : 'NULL',
//       phone: json.containsKey('phone') ? json['phone'] ?? 'NULL' : 'NULL',
//     );
//   }
// }
