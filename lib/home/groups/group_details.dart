import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:fast_contacts/fast_contacts.dart';
import 'package:permission_handler/permission_handler.dart';

class GroupDetailsScreen extends StatefulWidget {
  final String groupName;

  const GroupDetailsScreen({Key? key, required this.groupName}) : super(key: key);

  @override
  State<GroupDetailsScreen> createState() => _GroupDetailsScreenState();
}

class _GroupDetailsScreenState extends State<GroupDetailsScreen> {
  List<Contact> contacts = [];
  final ValueNotifier<Set<Contact>> selectedContacts = ValueNotifier({});
  bool isLoading = true;
  List<String> registeredNumbers = [];
   List<String> phoneNumbers = [];

  @override
  void initState() {
    super.initState();
    requestPermissions();
  }

  Future<void> requestPermissions() async {
    if (await Permission.contacts.request().isGranted) {
      fetchContacts();
    } else {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Contacts permission is required to fetch contacts')),
      );
    }
  }


  Future<void> fetchContacts() async {
    print('Fetching contacts');
    try {
      final fetchedContacts = await FastContacts.getAllContacts();
      print('Contacts fetched: ${fetchedContacts.length}');
      setState(() {
        contacts = fetchedContacts;
        isLoading = false;
      });
      extractPhoneNumbers(fetchedContacts);
    } catch (e) {
      print('Error fetching contacts: $e');
      setState(() {
        isLoading = false;
      });
    }
  }
//  Future<void> fetchContacts() async {
//     print('Fetching contacts');
//     try {
//       final fetchedContacts = await FastContacts.getAllContacts();
//       print('Contacts fetched: ${fetchedContacts}');
//       setState(() {
//         contacts = fetchedContacts;
//         isLoading = false;
//       });
//       validateContacts(fetchedContacts.toSet());
//     } catch (e) {
//       print('Error fetching contacts: $e');
//       setState(() {
//         isLoading = false;
//       });
//     }
//   }
  void extractPhoneNumbers(List<Contact> contacts) {
    final numbers = contacts
        .where((contact) => contact.phones.isNotEmpty)
        .map((contact) => contact.phones.first.number)
        .toList();
    setState(() {
      phoneNumbers = numbers;
    });
    print('Extracted phone numbers: $phoneNumbers');
  }

Future<void> validateContacts(Set<Contact> contactsToValidate) async {
  final numbers = contactsToValidate
      .where((contact) => contact.phones.isNotEmpty)
      .map((contact) => contact.phones.first.number)
      .toList();

  final response = await http.post(
    Uri.parse('http://safewent.com:8000/api//validate-contact'),
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode({"numbers": numbers}),
  );

  if (response.statusCode == 200) {
    final responseData = jsonDecode(response.body);
    if (responseData['success'] == true) {
      setState(() {
        registeredNumbers = (responseData['registeredNumbers'] as List<dynamic>)
            .map((item) => (item as Map<String, dynamic>)['phone'] as String)
            .toList();
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text('Registered contacts: ${registeredNumbers.join(', ')}')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(responseData['message'])),
      );
    }
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Failed to validate contacts')),
    );
  }
}


  void showAddContactDialog() async {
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
            padding: EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Select Contacts',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: ValueListenableBuilder<Set<Contact>>(
                    valueListenable: selectedContacts,
                    builder: (context, value, child) {
                      return ListView.builder(
                        itemCount: contacts.length,
                        itemBuilder: (context, i) {
                          final contact = contacts[i];
                          final isSelected = value.contains(contact);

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
                            onTap: () {
                              if (isSelected) {
                                selectedContacts.value.remove(contact);
                              } else {
                                selectedContacts.value.add(contact);
                              }
                              selectedContacts.notifyListeners();
                            },
                          );
                        },
                      );
                    },
                  ),
                ),
                Align(
                  alignment: Alignment.bottomRight,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context, selectedContacts.value);
                    },
                    child: const Text('Add Selected'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );

    if (updatedSelectedContacts != null) {
      selectedContacts.value = updatedSelectedContacts;
      validateContacts(updatedSelectedContacts);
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
              backgroundColor: Colors.blue,
              child: IconButton(
                onPressed: () {},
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
                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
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
                backgroundColor: Colors.blue,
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
                : ListView.builder(
                    itemCount: contacts.length,
                    shrinkWrap: true,
                    itemBuilder: (context, i) {
                      final contact = contacts[i];
                      // return ListTile(
                      //   title: Text(contact.displayName ?? 'No Name'),
                      //   subtitle: Text(contact.phones.isNotEmpty
                      //       ? contact.phones.first.number
                      //       : 'No Number'),
                      // );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
