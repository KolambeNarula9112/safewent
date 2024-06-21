import 'package:flutter/material.dart';
import 'package:fast_contacts/fast_contacts.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class GroupDetailsScreen extends StatefulWidget {
  const GroupDetailsScreen({Key? key}) : super(key: key);

  @override
  State<GroupDetailsScreen> createState() => _GroupDetailsScreenState();
}

class _GroupDetailsScreenState extends State<GroupDetailsScreen> {
  List<Contact> contacts = [];
  Set<Contact> selectedContacts = {};
  bool isLoading = true;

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
    try {
      final fetchedContacts = await FastContacts.getAllContacts();
      setState(() {
        contacts = fetchedContacts;
        isLoading = false;
      });
    } catch (e) {
      print('Error fetching contacts: $e');
      setState(() {
        isLoading = false;
      });
    }
  }

  void showAddContactDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: Container(
            width: 90.w,
            height: 60.h,
            padding: EdgeInsets.all(10.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Select Contacts',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 2.h),
                Expanded(
                  child: ListView.builder(
                    itemCount: contacts.length,
                    itemBuilder: (context, i) {
                      final contact = contacts[i];
                      final isSelected = selectedContacts.contains(contact);
                      return ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Colors.grey,
                          child: Text(
                            contact.displayName != null && contact.displayName!.isNotEmpty
                                ? contact.displayName![0]
                                : 'N',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                        title: Text(
                          contact.displayName ?? 'No Name',
                          style: TextStyle(fontSize: 16.sp),
                        ),
                        subtitle: Text(
                          contact.phones.isNotEmpty ? contact.phones.first.number : 'No Number',
                          style: TextStyle(fontSize: 14.sp),
                        ),
                        trailing: Checkbox(
                          value: isSelected,
                          onChanged: (bool? value) {
                            setState(() {
                              if (value == true) {
                                selectedContacts.add(contact);
                              } else {
                                selectedContacts.remove(contact);
                              }
                            });
                          },
                        ),
                        onTap: () {
                          setState(() {
                            if (isSelected) {
                              selectedContacts.remove(contact);
                            } else {
                              selectedContacts.add(contact);
                            }
                          });
                        },
                      );
                    },
                  ),
                ),
                Align(
                  alignment: Alignment.bottomRight,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      // Handle the selected contacts
                      print("Selected contacts: $selectedContacts");
                    },
                    child: Text('Add Selected'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.keyboard_arrow_left,
            color: Colors.black,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 5.w),
            child: CircleAvatar(
              radius: 20,
              backgroundColor: Colors.blue,
              child: IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.check,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: 90.w,
            margin: EdgeInsets.symmetric(horizontal: 5.w),
            padding: EdgeInsets.symmetric(vertical: 2.h),
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: Colors.grey, width: 1),
              ),
            ),
            child: Column(
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.red,
                      radius: 20.w,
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
                        child: const Icon(
                          Icons.edit,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 2.h,
                ),
                const Text(
                  'Group Name',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 2.h,
          ),
          ListTile(
            leading: Padding(
              padding: EdgeInsets.zero,
              child: CircleAvatar(
                radius: 10.w,
                backgroundColor: Colors.blue,
                child: IconButton(
                  onPressed: () {
                    showAddContactDialog();
                  },
                  icon: const Icon(
                    Icons.add,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            title: const Text(
              'Add New Member',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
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
                      return ListTile(
                        // leading: CircleAvatar(
                        //   radius: 10.w,
                        //   backgroundColor: Colors.grey,
                        // ),
                        // title: Text(
                        //   contact.displayName ?? 'No Name',
                        //   style: const TextStyle(
                        //     fontWeight: FontWeight.w600,
                        //     fontSize: 14,
                        //   ),
                        // ),
                        // subtitle: Text(
                        //   contact.phones.isNotEmpty ? contact.phones.first.number : 'No Number',
                        //   style: TextStyle(
                        //     fontWeight: FontWeight.w600,
                        //     fontSize: 12,
                        //     color: Colors.grey,
                        //   ),
                        // ),
                        // trailing: IconButton(
                        //   icon: const Icon(
                        //     Icons.remove_circle,
                        //     color: Colors.red,
                        //   ),
                        //   onPressed: () {},
                        // ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
