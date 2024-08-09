import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:fast_contacts/fast_contacts.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:softwent/api/api_calls.dart';
import 'package:softwent/home/groups/mapscreen.dart';
import 'package:softwent/models/contacts/verifyContacts.dart';
import 'package:softwent/styles/styles.dart';

// import '../../api/api_urls.dart';
// import '../../constants/constants.dart';

// class GroupDetailsScreen extends StatefulWidget {
//   final String groupName;
//   final String groupId;

//   const GroupDetailsScreen(
//       {Key? key, required this.groupName, required this.groupId})
//       : super(key: key);

//   @override
//   State<GroupDetailsScreen> createState() => _GroupDetailsScreenState();
// }

// class _GroupDetailsScreenState extends State<GroupDetailsScreen> {
//   List<Contact> contacts = [];
//   final ValueNotifier<Set<Contact>> selectedContacts = ValueNotifier({});
//   bool isLoading = true;
//   List<RegisteredNumbers> registeredNumbers = [];
//   List<String> phoneNumbers = [];
//   List<Contact> registeredContacts = [];
//   List<Contact> addedMembers = [];
//   List<dynamic> groupMembers = [];
//   bool isSwitched = false;

//   @override
//   void initState() {
//     super.initState();
//     requestPermissions();
//     getGroupsMembers();
//   }

//   void updateGroupMembers() async {
//     await getGroupsMembers();
//   }

//   Future<void> requestPermissions() async {
//     print('Requesting contacts permission');
//     if (await Permission.contacts.request().isGranted) {
//       print('Contacts permission granted');
//       fetchContacts();
//     } else {
//       print('Contacts permission denied');
//       setState(() {
//         isLoading = false;
//       });
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//             content: Text('Contacts permission is required to fetch contacts')),
//       );
//     }
//   }

//   Future<void> fetchContacts() async {
//     print('Fetching contacts');
//     try {
//       final fetchedContacts = await FastContacts.getAllContacts();
//       print('Contacts fetched: ${fetchedContacts}');
//       final filteredContacts = _filterContacts(fetchedContacts);
//       print('Filtered contacts: ${filteredContacts.length}');
//       setState(() {
//         contacts = filteredContacts;
//         isLoading = false;
//       });
//       await _validateContacts(filteredContacts);
//       // extractPhoneNumbers(filteredContacts);
//     } catch (e) {
//       print('Error fetching contacts: $e');
//       setState(() {
//         isLoading = false;
//       });
//     }
//   }

//   List<Contact> _filterContacts(List<Contact> contacts) {
//     print('Filtering contacts');
//     return contacts.where((contact) {
//       return contact.phones.isNotEmpty &&
//           contact.phones.first.number.startsWith('+91');
//     }).toList();
//   }

  void extractPhoneNumbers(List<Contact> contacts) {
    print('Extracting phone numbers');
    final numbers = contacts
        .where((contact) => contact.phones.isNotEmpty)
        .map((contact) => contact.phones.first.number)
        .toList();
    setState(() {
      phoneNumbers = numbers;
    });
    print('Extracted phone numbers: $phoneNumbers');
  }

  Future<void> _validateContacts(List<Contact> contacts) async {
    print('Validating contacts');
    final numbers = contacts
        .where((contact) => contact.phones.isNotEmpty)
        .map((contact) => contact.phones.first.number)
        .toList();

    final response = await http.post(
      Uri.parse('http://safewent.com:8000/api/validate-contact'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({"numbers": numbers}),
    );

    if (response.statusCode == 200) {
      print('Validation response received');
      final responseData = jsonDecode(response.body);
      if (responseData['success'] == true) {
        print('Validation successful');
        setState(() {
          registeredNumbers =
              (responseData['registeredNumbers'] as List<dynamic>)
                  .map((item) => RegisteredNumbers.fromJson(item))
                  .toList();
        });
        // ScaffoldMessenger.of(context).showSnackBar(
        //   SnackBar(
        //       content:
        //           Text('Registered contacts: ${registeredNumbers.join(', ')}')),
        // );
      } else {
        print('Validation failed: ${responseData['message']}');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(responseData['message'])),
        );
      }
    } else {
      print('Error validating contacts: ${response.statusCode}');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to validate contacts')),
      );
    }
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
          for(var item in tempGroupMembers) {
            if(!uniqueUsers.contains(item['userid']['_id'])) {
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

  void showAddContactDialog() async {
    print('Showing add contact dialog ${contacts.length}');
    // contacts.removeWhere((element) => !registeredNumbers
    //     .contains(element.phones[0].number.replaceAll('+91 ', '')));
    final filteredContacts = contacts.where((contact) {
      bool numberFound = false;
      for (var nummm in registeredNumbers) {
        if (nummm.phone == contact.phones[0].number.replaceAll('+91 ', '')) {
          numberFound = true;
          break;
        }
      }

      return !addedMembers.contains(contact) && numberFound;
      // registeredNumbers
      //     .contains(contact.phones[0].number.replaceAll('+91 ', ''));
    }).toList();

    print('Showing add contact dialog ${contacts.length}');
    final updatedSelectedContacts = await showDialog<Set<Contact>>(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: Container(
            width: MediaQuery.of(context).size.width * 0.9,
            height: MediaQuery.of(context).size.height * 0.6,
            padding: const EdgeInsets.only(
              top: 20,
              left: 10,
              right: 10,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Center(
                  child: Text(
                    'Registered Contacts',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: ValueListenableBuilder<Set<Contact>>(
                    valueListenable: selectedContacts,
                    builder: (context, value, child) {
                      return ListView.builder(
                        itemCount: filteredContacts.length,
                        itemBuilder: (context, i) {
                          final contact = filteredContacts[i];
                          bool isSelected = value.contains(contact);
                          return ListTile(
                            leading: Checkbox(
                              value: isSelected,
                              onChanged: (bool? value) {
                                if (value == true) {
                                  selectedContacts.value.add(contact);
                                } else {
                                  selectedContacts.value.remove(contact);
                                }
                                selectedContacts.notifyListeners();
                              },
                            ),
                            title: Text(contact.displayName ?? 'No Name'),
                            subtitle: Text(contact.phones.isNotEmpty
                                ? contact.phones.first.number
                                : 'No Number'),
                          );
                        },
                      );
                    },
                  ),
                ),
                Align(
                  alignment: Alignment.bottomRight,
                  child: Padding(
                    padding:
                        const EdgeInsets.only(left: 25, right: 25, bottom: 10),
                    child: Row(
                      children: [
                        ElevatedButton(
                          style: ButtonStyle(
                            backgroundColor:
                                MaterialStateProperty.all<Color>(primary1),
                          ),
                          onPressed: () async {
                            List<Map<String, dynamic>> members =
                                selectedContacts.value.map((contact) {
                              String userId = Constants.userIDVal;
                              for (var nummm in registeredNumbers) {
                                if (nummm.phone ==
                                    contact.phones[0].number
                                        .replaceAll('+91 ', '')) {
                                  userId = nummm.sId!;
                                }
                              }

                              print("User ID: ${contact.phones} //");

                              return {
                                "userid": userId,
                                "shareLocationInGroup": false,
                              };
                            }).toList();

                            Map<String, dynamic> body = {
                              "groupid": widget.groupId,
                              "members": members,
                            };
                            print('Request Body: $body'); // Debugging line
                            final response = await http.post(
                              Uri.parse(
                                  'http://safewent.com:8000/api/groupmembers'),
                              headers: {
                                'Content-Type': 'application/json',
                                'Authorization': 'Bearer ${Constants.tokenVal}',
                              },
                              body: jsonEncode(body),
                            );
                            print(
                                'Response Status: ${response.statusCode}'); // Debugging line
                            print(
                                'Response Body: ${response.body}'); // Debugging line
                            if (response.statusCode == 200) {
                              final responseData = jsonDecode(response.body);
                              if (responseData['success'] == true) {
                                setState(() {
                                  registeredContacts
                                      .addAll(selectedContacts.value);
                                  addedMembers.addAll(selectedContacts.value);
                                });
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                      content: Text(
                                          'Members added to group successfully')),
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                      content: Text(
                                          'Failed to add members: ${responseData['message']}')),
                                );
                              }
                            }
                            // if (response.statusCode == 200) {
                            //   final responseData = jsonDecode(response.body);
                            //   if (responseData['success'] == true) {
                            //     setState(() {
                            //       registeredContacts
                            //           .addAll(selectedContacts.value);
                            //       addedMembers = [];
                            //       addedMembers.addAll(selectedContacts.value);
                            //     });
                            //     print(
                            //         'Added members: ${addedMembers.map((c) => c.displayName).join(', ')}');
                            //     ScaffoldMessenger.of(context).showSnackBar(
                            //       SnackBar(
                            //           content: Text(
                            //               'Members added to group successfully')),
                            //     );
                            //   } else {
                            //     ScaffoldMessenger.of(context).showSnackBar(
                            //       SnackBar(
                            //           content: Text(
                            //               'Failed to add members: ${responseData['message']}')),
                            //     );
                            //   }
                            // } else {
                            //   ScaffoldMessenger.of(context).showSnackBar(
                            //     SnackBar(
                            //         content: Text('Failed to add members')),
                            //   );
                            // }

                            Navigator.pop(context, selectedContacts.value);
                            updateGroupMembers();
                          },
                          child: const Text(
                            'Add',
                            style: TextStyle(color: white),
                          ),
                        ),
                        const Spacer(),
                        ElevatedButton(
                          style: ButtonStyle(
                            backgroundColor:
                                MaterialStateProperty.all<Color>(primary1),
                          ),
                          onPressed: () {
                            print('Closing add contact dialog');
                            Navigator.pop(context, selectedContacts.value);
                          },
                          child: const Text('Close',
                              style: TextStyle(color: white)),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );

    if (updatedSelectedContacts != null) {
      print('Updated selected contacts: $updatedSelectedContacts');
      selectedContacts.value = updatedSelectedContacts;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.keyboard_arrow_left, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              radius: 20,
              backgroundColor: primary1,
              child: IconButton(
                onPressed: () {
                  print("map page nav");
                  Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MapScreen(),
                  ),
                );
                },
                icon: const Icon(Icons.check, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: MediaQuery.of(context).size.width * 0.9,
            margin: const EdgeInsets.symmetric(horizontal: 16.0),
            padding: const EdgeInsets.symmetric(vertical: 16.0),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: Colors.grey, width: 1)),
            ),
            child: Column(
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    const CircleAvatar(
                      backgroundColor: Colors.red,
                      radius: 40,
                    ),
                    Positioned(
                      right: -10,
                      bottom: 0,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          shape: const CircleBorder(),
                        ),
                        child: const Icon(Icons.edit, color: Colors.white),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16.0),
                Text(
                  widget.groupName,
                  style: const TextStyle(
                      fontWeight: FontWeight.w600, fontSize: 16),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),
          ListTile(
            leading: Padding(
              padding: EdgeInsets.zero,
              child: CircleAvatar(
                radius: 20,
                backgroundColor: primary1,
                child: IconButton(
                  onPressed: showAddContactDialog,
                  icon: const Icon(Icons.add, color: Colors.white),
                ),
              ),
            ),
            title: const Text(
              'Add New Member',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
            ),
          ),
          Flexible(
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : groupMembers.isNotEmpty
                    ? ListView.builder(
                        itemCount: groupMembers.length,
                        itemBuilder: (context, index) {
                          final member = groupMembers[index];
                          return Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 5),
                            child: Container(
                              decoration: BoxDecoration(
                                  border: Border.all(
                                    color: primary1,
                                  ),
                                  borderRadius: BorderRadius.circular(10)),
                              child: ListTile(
                                title: Text(
                                    member['userid']['name']?.toString() ??
                                        'No User ID'),
                                subtitle: Text(
                                    member['userid']['phone']?.toString() ??
                                        'No User ID'),
                              ),
                            ),
                          );
                        },
                      )
                    : const Center(child: Text('No group members found')),
          ),
        ],
      ),
    );
  }
}
