import 'dart:convert';
import 'package:fast_contacts/fast_contacts.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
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
  List<Contact> filteredContacts = [];
  final ValueNotifier<Set<Contact>> selectedContacts = ValueNotifier({});
  List<dynamic> groupMembers = [];
  List<Contact> contacts = [];
  bool isLoading = true;
  List<String> phoneNumbers = [];
  List<RegisteredNumbers> registeredNumbers = [];
  List<Contact> registeredContacts = [];
  List<Contact> addedMembers = [];

  @override
  void initState() {
    super.initState();
    requestPermissions();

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

  void updateGroupMembers() async {
    await getGroupsMembers();
  }

  Future<void> requestPermissions() async {
    print('Requesting contacts permission');
    if (await Permission.contacts.request().isGranted) {
      print('Contacts permission granted');
      fetchContacts();
    } else {
      print('Contacts permission denied');
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text('Contacts permission is required to fetch contacts')),
      );
    }
  }

  Future<void> fetchContacts() async {
    print('Fetching contacts');
    try {
      final fetchedContacts = await FastContacts.getAllContacts();
      print('Contacts fetched: ${fetchedContacts.length}');

      // Filter contacts based on phone numbers
      var filteredContacts = _filterContacts(fetchedContacts);
      print('Filtered contacts: ${filteredContacts.length}');

      await _validateContacts(filteredContacts);

      // Further filter based on registered numbers
      filteredContacts = filteredContacts.where((contact) {
        bool numberFound = false;
        for (var nummm in registeredNumbers) {
          if (nummm.phone == contact.phones[0].number.replaceAll('+91 ', '')) {
            numberFound = true;
            break;
          }
        }
        return !widget.addedMembers.contains(contact) && numberFound;
      }).toList();

      // Add the debugging print statement here
      print(
          'Filtered Contacts: ${filteredContacts.map((c) => c.displayName).toList()}');

      print('Further Filtered Contacts: ${filteredContacts.length}');

      setState(() {
        this.filteredContacts = filteredContacts; // Update the state here
        isLoading = false;
      });
    } catch (e) {
      print('Error fetching contacts: $e');
      setState(() {
        isLoading = false;
      });
    }
  }

  List<Contact> _filterContacts(List<Contact> contacts) {
    print('Filtering contacts');
    return contacts.where((contact) {
      return contact.phones.isNotEmpty &&
          contact.phones.first.number.startsWith('+91');
    }).toList();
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
        // Print registered numbers
        print(
            'Registereds Numbers: ${registeredNumbers.map((e) => e.toJson()).toList()}');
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

  String _getSelectedContactNames() {
    return selectedContacts.value
        .map((contact) => contact.displayName ?? 'No Name')
        .join(', ');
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
        padding: const EdgeInsets.only(left: 30, top: 5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Display selected contacts
            SizedBox(
              height: 60,
              child: ValueListenableBuilder<Set<Contact>>(
                valueListenable: selectedContacts,
                builder: (context, value, child) {
                  return ListView(
                    scrollDirection: Axis.horizontal,
                    children: value.map((contact) {
                      return Container(
                        margin: const EdgeInsets.only(right: 8),
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            CircleAvatar(
                              radius: 25,
                              backgroundColor: Colors.blue,
                              child: Text(
                                contact.displayName![0],
                                style: const TextStyle(
                                    color: Colors.white, fontSize: 20),
                              ),
                            ),
                            Positioned(
                              right: -7,
                              bottom: 8,
                              child: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    selectedContacts.value.remove(contact);
                                  });
                                  selectedContacts.notifyListeners();
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        color: Colors.white, width: 2),
                                  ),
                                  child: const CircleAvatar(
                                    radius: 8,
                                    backgroundColor: Colors.black,
                                    child: Icon(Icons.close,
                                        size: 14, color: Colors.white),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            Text(
              "Registered Numbers:",
              style: smallTextSemiBold.copyWith(color: Colors.black),
            ),
            const SizedBox(height: 10),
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
                        contentPadding:const EdgeInsets.only(left:4),
                        leading: GestureDetector(
                          onTap: () {
                            if (isSelected) {
                              selectedContacts.value.remove(contact);
                            } else {
                              selectedContacts.value.add(contact);
                            }
                            selectedContacts.notifyListeners();
                          },
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              CircleAvatar(
                                radius: 25,
                                backgroundColor: Colors.blue,
                                // backgroundColor:
                                //     isSelected ? Colors.blue : Colors.grey,
                                // child: Icon(
                                //   isSelected ? Icons.check : Icons.person,
                                //   color: Colors.white,
                                // ),
                              ),
                              if (isSelected)
                                Positioned(
                                  right: -7,
                                  bottom: -7,
                                  child: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        selectedContacts.value.remove(contact);
                                      });
                                      selectedContacts.notifyListeners();
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                            color: Colors.white, width: 2),
                                      ),
                                      child: const CircleAvatar(
                                        radius: 10,
                                        backgroundColor: Colors.black,
                                        child: Icon(Icons.close,
                                            size: 14, color: Colors.white),
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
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
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        elevation: 0,
        backgroundColor: primary1,
        onPressed: () async {
          List<Map<String, dynamic>> members =
              selectedContacts.value.map((contact) {
            String userId = Constants.userIDVal;
            for (var nummm in widget.registeredNumbers) {
              if (nummm.phone ==
                  contact.phones[0].number.replaceAll('+91 ', '')) {
                userId = nummm.sId!;
              }
            }

            return {
              "userid": userId,
              "shareLocationInGroup": false,
            };
          }).toList();

          Map<String, dynamic> body = {
            "groupid": widget.groupId,
            "members": members,
          };

          final response = await http.post(
            Uri.parse('http://safewent.com:8000/api/groupmembers'),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer ${Constants.tokenVal}',
            },
            body: jsonEncode(body),
          );

          if (response.statusCode == 200) {
            final responseData = jsonDecode(response.body);
            if (responseData['success'] == true) {
              Navigator.pop(context, selectedContacts.value);
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                    content: Text(
                        'Failed to add members: ${responseData['message']}')),
              );
            }
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Failed to add members')),
            );
          }
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
