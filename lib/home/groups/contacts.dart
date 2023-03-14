import 'package:fast_contacts/fast_contacts.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:softwent/models/user_contacts_model.dart';

import '../../styles/styles.dart';

class AddContactsScreen extends StatefulWidget {
  const AddContactsScreen({Key? key}) : super(key: key);

  @override
  State<AddContactsScreen> createState() => _AddContactsScreenState();
}

class _AddContactsScreenState extends State<AddContactsScreen> {

  late UserContactsModel selectedContacts;

  late List<bool> isContactSelected;
  late UserContactsModel allContacts;
  bool contactsFetched = false;

  @override
  void initState() {
    // TODO: implement initState
    loadContacts();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.keyboard_arrow_left,
            color: black,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        leadingWidth: 5.w,
        title: const Text(
          'Contacts',
          style: heading5,
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 5.w),
            child: CircleAvatar(
              radius: 20,
              backgroundColor: primary1,
              child: IconButton(
                onPressed: (){
                  selectedContacts = UserContactsModel(contact: []);
                  for(int i = 0; i < allContacts.contact.length ; i++){
                    if (isContactSelected[i]){
                      selectedContacts.contact.add(allContacts.contact[i]);
                    }
                  }

                  Navigator.of(context).pop(selectedContacts);
                },
                icon: const Icon(
                  Icons.check,
                  color: white,
                ),
              ),
            ),
          ),
        ],
      ),
      body: contactsFetched
          ? ListView.builder(
              itemCount: allContacts.contact.length,
              shrinkWrap: true,
              itemBuilder: (context, i) {
                return ListTile(
                  leading: CircleAvatar(
                    radius: 10.w,
                    backgroundColor: cancel3,
                  ),
                  title: Text(
                    allContacts.contact[i].name,
                    style: smallTextSemiBold,
                  ),
                  subtitle: Text(
                    allContacts.contact[i].phone,
                    style: extraSmallTextSemiBold.copyWith(color: gray3),
                  ),
                  trailing: IconButton(
                    icon: Checkbox(
                      value: isContactSelected[i],
                      activeColor: primary1,
                      onChanged: (bool? value) {
                        setState(() {
                          if (value != null) {
                            isContactSelected[i] = value;
                          }
                        });
                      },
                    ),
                    onPressed: () {},
                  ),
                );
              },
            )
          : const Center(
              child: CircularProgressIndicator(),
            ),
    );
  }

  Future<UserContactsModel>? loadContacts() async {
    List<UserContact> contacts = [];
    try {
      List<Contact> phoneContacts = await FastContacts.getAllContacts();
      for (var c in phoneContacts) {
        contacts.add(UserContact(
          name: c.displayName,
          phone: c.phones.isNotEmpty ? c.phones[0].number : '',
        ));
      }
      allContacts = UserContactsModel(contact: contacts);
      isContactSelected = List.generate(allContacts.contact.length, (index) {
        return false;
      });
      setState(() {
        contactsFetched = true;
      });
    } on PlatformException catch (e) {
      print('GET CONTACTS EXCEPTION: $e');
    }
    return UserContactsModel(contact: contacts);
  }
}
