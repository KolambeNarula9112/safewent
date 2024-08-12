import 'dart:convert';
import 'package:fast_contacts/fast_contacts.dart';
import 'package:flutter/material.dart';
import 'package:softwent/api/api_calls.dart';
import 'package:softwent/constants/constants.dart';
import 'package:softwent/models/contacts/verifyContacts.dart';
import 'package:http/http.dart' as http;
import 'package:softwent/styles/styles.dart';

class AddContactPage extends StatefulWidget {
  final List<Contact> contacts;
  List<RegisteredNumbers> registeredNumbers;
  final Set<Contact> addedMembers;
  final ValueNotifier<Set<Contact>> selectedContacts;
  final String groupId;

  AddContactPage({
    Key? key,
    required this.contacts,
    required this.registeredNumbers,
    required this.addedMembers,
    required this.selectedContacts,
    required this.groupId,
  }) : super(key: key);

  @override
  _AddContactPageState createState() => _AddContactPageState();
}

class _AddContactPageState extends State<AddContactPage> {
  late List<Contact> filteredContacts;
  List<dynamic> groupMembers = [];

  @override
  void initState() {
    super.initState();

    // Filter contacts to show only those that are registered
    filteredContacts = widget.contacts.where((contact) {
      // Check if the contact has a phone number
      if (contact.phones.isEmpty) {
        print('Contact ${contact.displayName} has no phone numbers.');
        return false;
      }

      String contactNumber =
          contact.phones[0].number.replaceAll('+91 ', '').replaceAll(' ', '');
      print('Contact Number: $contactNumber');

      // Check if the contact's phone number matches any registered number
      bool isRegistered = widget.registeredNumbers.any((nummm) {
        String registeredNumber = nummm.phone!.replaceAll(' ', '');
        print('Comparing with Registered Number: $registeredNumber');
        return registeredNumber == contactNumber;
      });

      // Check if the contact is not already added
      bool isNotAdded = !widget.addedMembers.contains(contact);

      return isRegistered && isNotAdded;
    }).toList();

    // Debugging the filtered contacts
    print('Filtered Contacts: ${filteredContacts.length}');
    for (var contact in filteredContacts) {
      print(
          'Contact: ${contact.displayName}, Phone: ${contact.phones.isNotEmpty ? contact.phones[0].number : 'No Number'}');
    }
    print('Registered Numbers: ${widget.registeredNumbers.length}');
    for (var number in widget.registeredNumbers) {
      print('Registered Number: ${number.phone}');
    }

    getGroupsMembers();
  }

  Future<void> getGroupsMembers() async {
    String userId = Constants.userIDVal;
    print('User ID: $userId');

    String groupmembers = 'api/groupmembers/${widget.groupId}';
    print('----------Groups URL: $groupmembers');

    APICalls apiCalls = APICalls(path: groupmembers, body: {});

    await apiCalls.getData().then((response) {
      print('API response: $response');
      groupMembers = [];
      if (response != null &&
          response['body'].containsKey('success') &&
          response['body']['success'] == true &&
          response['body'].containsKey('data') &&
          response['body']['data'] is List) {
        setState(() {
          List tempGroupMembers =
              List<Map<String, dynamic>>.from(response['body']['data']);
          List<String> uniqueUsers = [];
          for (var item in tempGroupMembers) {
            if (!uniqueUsers.contains(item['userid']['_id'])) {
              uniqueUsers.add(item['userid']['_id']);
              groupMembers.add(item);
            }
          }
          print('Group members data: $groupMembers');
        });
      } else {
        print('API response does not contain success or data');
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Failed to fetch groups'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }).catchError((error) {
      print("Error fetching groups: $error");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.keyboard_arrow_left, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          "Add Members",
          style: largeeTextSemiBold.copyWith(color: primary1),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search, size: 28),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 30),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start, // Align items to the start
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                // CircleAvatar
                const CircleAvatar(
                  radius: 25,
                  backgroundColor: Colors.blue,
                ),
                // Positioned cross icon
                Positioned(
                  right: -5,
                  bottom: 2,
                  child: GestureDetector(
                    onTap: () {
                      // Handle cross icon tap
                      print('Cross icon tapped');
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white,
                          width: 2,
                        ),
                      ),
                      child: const CircleAvatar(
                        radius: 8,
                        backgroundColor: Colors.black,
                        child: Icon(
                          Icons.close,
                          size: 12,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Text(
              "Nameeee",
              style: extraSmallTextMedium.copyWith(
                  color: Colors.black.withOpacity(0.5)),
            ),
            const SizedBox(height: 2),
            Divider(
              color: Colors.grey.withOpacity(0.2),
              thickness: 1,
              endIndent: 32,
            ),
            Expanded(
              child: ListView.builder(
                itemCount: 10, // Replace with your actual item count
                itemBuilder: (context, index) {
                  return ListTile(
                    dense: true,

                    contentPadding: const EdgeInsets.symmetric(horizontal: 0),
                    leading: const CircleAvatar(
                      backgroundColor: Colors.blue,
                      child: Icon(Icons.person, color: Colors.white),
                    ),
                    title: Text("Member $index",style: smallTextSemiBold,),
                    subtitle: Text("Subtitle $index",style: extraSmallTextRegular.copyWith(color: Colors.black.withOpacity(0.5)),),
                    onTap: () {
                      // Handle item tap
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Registered Contacts'),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.check),
//             onPressed: () async {
//               List<Map<String, dynamic>> members =
//                   widget.selectedContacts.value.map((contact) {
//                 String userId = Constants.userIDVal;
//                 for (var nummm in widget.registeredNumbers) {
//                   if (nummm.phone ==
//                       contact.phones[0].number.replaceAll('+91 ', '')) {
//                     userId = nummm.sId!;
//                   }
//                 }

//                 return {
//                   "userid": userId,
//                   "shareLocationInGroup": false,
//                 };
//               }).toList();

//               Map<String, dynamic> body = {
//                 "groupid": widget.groupId,
//                 "members": members,
//               };

//               // Debugging the request body
//               print('Request Body: $body');

//               final response = await http.post(
//                 Uri.parse('http://safewent.com:8000/api/groupmembers'),
//                 headers: {
//                   'Content-Type': 'application/json',
//                   'Authorization': 'Bearer ${Constants.tokenVal}',
//                 },
//                 body: jsonEncode(body),
//               );

//               // Debugging the response
//               print('Response Status: ${response.statusCode}');
//               print('Response Body: ${response.body}');

//               if (response.statusCode == 200) {
//                 final responseData = jsonDecode(response.body);
//                 if (responseData['success'] == true) {
//                   setState(() {
//                     widget.addedMembers.addAll(widget.selectedContacts.value);
//                   });
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     SnackBar(
//                         content: Text('Members added to group successfully')),
//                   );
//                 } else {
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     SnackBar(
//                         content: Text(
//                             'Failed to add members: ${responseData['message']}')),
//                   );
//                 }
//               }

//               Navigator.pop(context, widget.selectedContacts.value);
//             },
//           ),
//         ],
//       ),
//        body: FutureBuilder<List<Contact>>(
//       future: Future.value(filteredContacts),
//       builder: (context, snapshot) {
//         if (snapshot.hasData && snapshot.data!.isNotEmpty) {
//           return Column(
//             children: [
//               Expanded(
//                 child: ValueListenableBuilder<Set<Contact>>(
//                   valueListenable: widget.selectedContacts,
//                   builder: (context, value, child) {
//                     return ListView.builder(
//                       itemCount: snapshot.data!.length,
//                       itemBuilder: (context, i) {
//                         final contact = snapshot.data![i];
//                         bool isSelected = value.contains(contact);
                        
//                         // Debug print to check the display name
//                         print('Displaying Contact: ${contact.displayName}');
                        
//                         return ListTile(
//                           leading: Checkbox(
//                             value: isSelected,
//                             onChanged: (bool? value) {
//                               if (value == true) {
//                                 widget.selectedContacts.value.add(contact);
//                               } else {
//                                 widget.selectedContacts.value.remove(contact);
//                               }
//                               widget.selectedContacts.notifyListeners();
//                             },
//                           ),
//                           title: Text(contact.displayName.isNotEmpty ? contact.displayName : 'Unnamed Contact'),
//                           subtitle: Text(contact.phones.isNotEmpty
//                               ? contact.phones.first.number
//                               : 'No Number'),
//                         );
//                       },
//                     );
//                   },
//                 ),
//               ),
//             ],
//           );
//         } else {
//           return const Center(
//             child: CircularProgressIndicator(),
//           );
//         }
//       },
//     ),
//   );
// }}