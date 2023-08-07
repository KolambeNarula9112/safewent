// import 'package:fast_contacts/fast_contacts.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:responsive_sizer/responsive_sizer.dart';
// import 'package:softwent/models/user_contacts_model.dart';
// import 'dart:typed_data' as td;
// import '../../styles/styles.dart';

// class AddContactsScreen extends StatefulWidget {
//   const AddContactsScreen({Key? key}) : super(key: key);

//   @override
//   State<AddContactsScreen> createState() => _AddContactsScreenState();
// }

// class _AddContactsScreenState extends State<AddContactsScreen> {
//   TextEditingController searchFor = TextEditingController();

//   late List<Contact> allContacts, searchedContacts, selectedContacts;
//   bool contactsFetched = false;

//   @override
//   void initState() {
//     // TODO: implement initState
//     loadContacts();
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: white,
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(
//             Icons.keyboard_arrow_left,
//             color: black,
//           ),
//           onPressed: () {
//             Navigator.pop(context);
//           },
//         ),
//         leadingWidth: 5.w,
//         title: const Text(
//           'Contacts',
//           style: heading5,
//         ),
//         actions: [
//           Padding(
//             padding: EdgeInsets.only(right: 5.w),
//             child: CircleAvatar(
//               radius: 20,
//               backgroundColor: primary1,
//               child: IconButton(
//                 onPressed: () {
//                   // selectedContacts = UserContactsModel(contact: []);
//                   // for (int i = 0; i < allContacts.contact.length; i++) {
//                   //   if (isContactSelected[i]) {
//                   //     selectedContacts.contact.add(allContacts.contact[i]);
//                   //   }
//                   // }

//                   Navigator.of(context).pop(selectedContacts);
//                 },
//                 icon: const Icon(
//                   Icons.check,
//                   color: white,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//       body: contactsFetched
//           ? SingleChildScrollView(
//               child: Column(
//                 children: [
//                   SizedBox(
//                     height: 6.h,
//                     width: 90.w,
//                     child: TextField(
//                       controller: searchFor,
//                       style: smallTextMedium,
//                       decoration: InputDecoration(
//                           focusedBorder: const OutlineInputBorder(
//                               borderSide: BorderSide(color: gray9, width: 2.0),
//                               borderRadius:
//                                   BorderRadius.all(Radius.circular(32))),
//                           enabledBorder: const OutlineInputBorder(
//                               borderSide: BorderSide(color: gray9, width: 2.0),
//                               borderRadius:
//                                   BorderRadius.all(Radius.circular(32))),
//                           hintStyle: smallTextRegular.copyWith(color: gray3),
//                           hintText: 'Search Products',
//                           suffixIcon: Icon(Icons.search)
//                           // icon: const Icon(Icons.search),
//                           ),
//                       keyboardType: TextInputType.emailAddress,
//                       onChanged: (searchTxt) {
//                         searchedContacts = [];
//                         for (int i = 0; i < allContacts.length; i++) {
//                           if (allContacts[i].displayName.contains(searchTxt)) {
//                             searchedContacts.add(allContacts[i]);
//                           }
//                         }
//                       },
//                       // onSubmitted: (s) {
//                       //   searchFor.text = s;
//                       // },
//                     ),
//                   ),
//                   for (int i = 0; i < searchedContacts.length; i++)
//                     ListTile(
//                       leading: _ContactImage(contact: searchedContacts[i]),
//                       title: Text(
//                         searchedContacts[i].displayName,
//                         style: smallTextSemiBold,
//                       ),
//                       subtitle: Text(
//                         searchedContacts[i].phones.isNotEmpty
//                             ? searchedContacts[i].phones[0].number
//                             : '',
//                         style: extraSmallTextSemiBold.copyWith(color: gray3),
//                       ),
//                       trailing: IconButton(
//                         icon: Checkbox(
//                           value: selectedContacts.contains(searchedContacts[i]),
//                           activeColor: primary1,
//                           onChanged: (bool? value) {
//                             if (value != null && value) {
//                               selectedContacts.add(searchedContacts[i]);
//                             } else {
//                               selectedContacts.remove(searchedContacts[i]);
//                             }
//                             if (this.mounted) setState(() {});
//                             // setState(() {
//                             //   if (value != null) {
//                             //     isContactSelected[i] = value;
//                             //   }
//                             // });
//                           },
//                         ),
//                         onPressed: () {},
//                       ),
//                     )
//                 ],
//               ),
//             )
//           : const Center(
//               child: CircularProgressIndicator(),
//             ),
//     );
//   }

//   Future<void> loadContacts() async {
//     await Permission.contacts.request();
//     allContacts = [];
//     try {
//       allContacts = await FastContacts.getAllContacts();
//       searchedContacts = allContacts;
//       selectedContacts = [];
//       // for (var c in phoneContacts) {
//       //   allContacts.add(UserContact(
//       //     name: c.displayName,
//       //     phone: c.phones.isNotEmpty ? c.phones[0].number : '',
//       //   ));
//       // }
//       // allContacts = UserContactsModel(contact: contacts);
//       // isContactSelected = List.generate(allContacts.contact.length, (index) {
//       //   return false;
//       // });
//       setState(() {
//         contactsFetched = true;
//       });
//     } on PlatformException catch (e) {
//       print('GET CONTACTS EXCEPTION: $e');
//     }
//     // return UserContactsModel(contact: contacts);
//   }
// }

// class _ContactImage extends StatefulWidget {
//   const _ContactImage({
//     Key? key,
//     required this.contact,
//   }) : super(key: key);

//   final Contact contact;

//   @override
//   __ContactImageState createState() => __ContactImageState();
// }

// class __ContactImageState extends State<_ContactImage> {
//   late Future<td.Uint8List?> _imageFuture;

//   @override
//   void initState() {
//     super.initState();
//     _imageFuture = FastContacts.getContactImage(widget.contact.id);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return FutureBuilder<td.Uint8List?>(
//       future: _imageFuture,
//       builder: (context, snapshot) => Container(
//         width: 56,
//         height: 56,
//         child: snapshot.hasData
//             ? Image.memory(snapshot.data!, gaplessPlayback: true)
//             : Icon(Icons.account_box_rounded),
//       ),
//     );
//   }
// }
