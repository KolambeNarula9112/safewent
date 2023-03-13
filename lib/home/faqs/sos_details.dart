import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:softwent/api/api_urls.dart';
import 'package:softwent/home/groups/contacts.dart';
import 'package:softwent/models/sos/sos_details_model.dart';
import 'package:softwent/models/user_contacts_model.dart';

import '../../api/api_calls.dart';
import '../../constants/constants.dart';
import '../../main.dart';
import '../../styles/styles.dart';

class SOSDetailsScreen extends StatefulWidget {
  const SOSDetailsScreen({Key? key}) : super(key: key);

  @override
  State<SOSDetailsScreen> createState() => _SOSDetailsScreenState();
}

class _SOSDetailsScreenState extends State<SOSDetailsScreen> {
  TextEditingController sosmsg = TextEditingController();
  bool dataFetched = false;
  late SOSDetailsModel sosDetailsModel;

  late UserContactsModel contactsToAdd;
  late UserContactsModel sosContacts;

  @override
  void initState() {
    // TODO: implement initState
    getSOSDetails();
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    sosmsg.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: white,
        elevation: 0,
        leadingWidth: 8.w,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: black,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'SOS Detail',
          style: heading5,
        ),
      ),
      backgroundColor: white,
      body: Padding(
        padding: EdgeInsets.all(5.w),
        child: dataFetched
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'SOS Message',
                    style: extraSmallTextMedium.copyWith(color: gray3),
                  ),
                  Container(
                    width: 90.w,
                    height: 20.h,
                    margin: EdgeInsets.symmetric(vertical: 2.h),
                    padding: EdgeInsets.all(2.h),
                    decoration: BoxDecoration(
                      color: background,
                      border: Border.all(color: gray9, width: 1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: TextField(
                      controller: sosmsg,
                      style: smallTextMedium,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintStyle: smallTextRegular.copyWith(color: gray3),
                        hintText: 'SOS Message Here',
                      ),
                      keyboardType: TextInputType.text,
                      onSubmitted: (s) {
                        sosmsg.text = s;
                      },
                      maxLines: 5,
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Constants.show();
                    },
                    style: ElevatedButton.styleFrom(
                      shape: const StadiumBorder(),
                      backgroundColor: primary9,
                      minimumSize: const Size.fromHeight(50),
                      elevation: 0,
                    ),
                    child: Text(
                      'Update',
                      style: normalTextBold.copyWith(color: primary1),
                    ),
                  ),
                  SizedBox(
                    height: 4.h,
                  ),
                  const Text(
                    'SOS Contacts',
                    style: heading5,
                  ),
                  SizedBox(
                    height: 2.h,
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: CircleAvatar(
                      radius: 10.w,
                      backgroundColor: primary1,
                      child: IconButton(
                        onPressed: () async {
                          await checkGetContacts();
                        },
                        icon: const Icon(
                          Icons.add,
                          color: white,
                        ),
                      ),
                    ),
                    title: const Text(
                      'Add New Member',
                      style: normalTextSemiBold,
                    ),
                  ),
                  Flexible(
                    child: ListView.builder(
                      itemCount: sosContacts.contact.length,
                      shrinkWrap: true,
                      itemBuilder: (context, i) {
                        return ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: CircleAvatar(
                            radius: 10.w,
                            backgroundColor: cancel3,
                          ),
                          title: Text(
                            sosContacts.contact[i].name,
                            style: smallTextSemiBold,
                          ),
                          subtitle: Text(
                            sosContacts.contact[i].phone,
                            style:
                                extraSmallTextSemiBold.copyWith(color: gray3),
                          ),
                          trailing: IconButton(
                            icon: const Icon(
                              Icons.remove_circle,
                              color: cancel1,
                            ),
                            onPressed: () {},
                          ),
                        );
                      },
                    ),
                  ),
                ],
              )
            : const Center(
                child: CircularProgressIndicator(),
              ),
      ),
    );
  }

  getSOSDetails() async {
    APICalls apiCalls = APICalls(path: '$sosContactsURL/${MyApp.userID}',
        // path: '$sosContactsURL/640198f201a57003256699e9',
        body: {});

    // try {
    // print('1');
    // print(Constants.userID);
    var response = await apiCalls.getData();
    // print(response);
    // print('2');
    // print('token ${MyApp.token}');
    // print('get SOS Details Response:  $response');
    if (response != null) {
      // print('3');
      sosDetailsModel = SOSDetailsModel.fromJSON(json: response);
      // print('4');

      sosmsg.text = sosDetailsModel.data.messageText;
      // print('5');
      sosContacts = sosDetailsModel.data.contacts;
      // print('6');
    } else {
      sosmsg.text = "";
      sosContacts = const UserContactsModel(contact: []);
    }
    setState(() {
      dataFetched = true;
    });
    // } catch (e) {
    //   print('Exception while calling GET SOS DETAILS API: $e');
    //   return false;
    // }
  }

  checkGetContacts() async {
    try {
      if (!await Permission.contacts.isGranted) {
        PermissionStatus contactPermissionStatus =
            await Permission.contacts.request();
        if (contactPermissionStatus == PermissionStatus.denied) {
          showPermissionDenied();
        }
      }
      if (await Permission.contacts.isGranted) {
        getContacts();
      }
    } catch (e) {
      print('Contact Permission: Error: $e');
    }
  }

  showPermissionDenied() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
          backgroundColor: cancel1,
          content: Text('Permission to Read Contacts Denied!')),
    );
  }

  getContacts() async {
    await Navigator.push(context,
            MaterialPageRoute(builder: (context) => AddContactsScreen()))
        .then((selectedContacts) {
      if (selectedContacts != null) {
        setState(() {
          contactsToAdd = selectedContacts;
        });
      }
    });
  }
}
