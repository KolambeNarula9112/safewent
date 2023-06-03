import 'dart:convert';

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

  late List<SOSContact> contactsToAdd;
  late List<SOSContact> sosContacts;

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
// <<<<<<< HEAD
//             ?
//         Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               'SOS Message',
//               style: extraSmallTextMedium.copyWith(color: gray3),
//             ),
//             Container(
//               width: 90.w,
//               height: 20.h,
//               margin: EdgeInsets.symmetric(vertical: 2.h),
//               padding: EdgeInsets.all(2.h),
//               decoration: BoxDecoration(
//                 color: background,
//                 border: Border.all(color: gray9, width: 1),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: TextField(
//                 controller: sosmsg,
//                 style: smallTextMedium,
//                 decoration: InputDecoration(
//                   border: InputBorder.none,
//                   hintStyle: smallTextRegular.copyWith(color: gray3),
//                   hintText: 'SOS Message Here',
//                 ),
//                 keyboardType: TextInputType.text,
//                 onSubmitted: (s) {
//                   sosmsg.text = s;
//                 },
//                 maxLines: 5,
//               ),
//             ),
//             ElevatedButton(
//               onPressed: ()async {
//                 // Constants.show();
//                 await updateSOSDetails().then((sosUpdated) {
//                   if (sosUpdated){
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       SnackBar(
//                         content: Text(
//                           'SOS Details Updated Successfully!',
//                           style: normalTextMedium.copyWith(color: white),
//                         ),
//                         backgroundColor: success1,
//                       ),
//                     );
//                   } else {
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       SnackBar(
//                         content: Text(
//                           'Something Went Wrong!!!',
//                           style: normalTextMedium.copyWith(color: white),
//                         ),
//                         backgroundColor: cancel1,
//                       ),
//                     );
//                   }
//                 });
//               },
//               style: ElevatedButton.styleFrom(
//                 shape: const StadiumBorder(),
//                 backgroundColor: primary9,
//                 minimumSize: const Size.fromHeight(50),
//                 elevation: 0,
//               ),
//               child: Text(
//                 'Update',
//                 style: normalTextBold.copyWith(color: primary1),
//               ),
//             ),
//             SizedBox(height: 2.h,),
//             const Text(
//               'SOS Contacts',
//               style: heading5,
//             ),
//             SizedBox(height: 2.h,),
//             ListTile(
//               contentPadding: EdgeInsets.zero,
//               leading: CircleAvatar(
//                   radius: 10.w,
//                   backgroundColor: primary1,
//                   child: IconButton(
//                     onPressed: ()async {
//                       await checkGetContacts();
//                     },
//                     icon: const Icon(Icons.add, color: white, ),
//                   ),
//                 ),
//               title: const Text('Add New Member', style: normalTextSemiBold,),
//             ),
//             Flexible(
//               child: ListView.builder(
//                 itemCount: sosContacts.contact.length,
//                 shrinkWrap: true,
//                 itemBuilder: (context, i){
//                   return ListTile(
//                     contentPadding: EdgeInsets.zero,
//                     leading: CircleAvatar(
//                       radius: 10.w,
//                       backgroundColor: cancel3,
//                       child: Text(sosContacts.contact[i].name[0]??'', style: heading3,),
//                     ),
//                     title: Text(sosContacts.contact[i].name, style: smallTextSemiBold,),
//                     subtitle: Text(sosContacts.contact[i].phone,style: extraSmallTextSemiBold.copyWith(color: gray3),),
//                     trailing: IconButton(
//                       icon: const Icon(Icons.remove_circle, color: cancel1,),
//                       onPressed: (){
//                         setState(() {
//                           sosContacts.contact.removeAt(i);
//                         });
//                       },
// =======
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
// >>>>>>> 5f7234dfad825902cbaf5d9bf5aff8cb244a6f29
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
                    onPressed: () async {
                      Constants.show();
                      await updateSOSDetails().then((value) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              value
                              ? 'SOS Details Updated Successfully.'
                              : 'Something Went Wrong. Could not Update SOS Details.',
                            ),
                            backgroundColor: value ? success1 : cancel1,
                          ),
                        );
                        Navigator.pop(context);
                      });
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
                      itemCount: sosContacts.length,
                      shrinkWrap: true,
                      itemBuilder: (context, i) {
                        return ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: CircleAvatar(
                            radius: 10.w,
                            backgroundColor: cancel3,
                          ),
                          title: Text(
                            sosContacts[i].name,
                            style: smallTextSemiBold,
                          ),
                          subtitle: Text(
                            sosContacts[i].phone,
                            style:
                                extraSmallTextSemiBold.copyWith(color: gray3),
                          ),
                          trailing: IconButton(
                            icon: const Icon(
                              Icons.remove_circle,
                              color: cancel1,
                            ),
                            onPressed: () {
                              setState((){
                                sosContacts.removeAt(i);
                              });
                            },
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

  getSOSDetails() async{
    APICalls apiCalls = APICalls(
      path: sosContactsURL,
      body: {}
    );

    // try{
      print(Constants.userIDVal);
      print(Constants.tokenVal);
      var response = await apiCalls.getData();
      print("----------------");
      print(response);
      // print('token ${Constants.token}');
      // print('get SOS Details Response:  $response');
      if (response != null) {
        sosDetailsModel = SOSDetailsModel.fromJSON(json: response);

        sosmsg.text = sosDetailsModel.data.messageText;
        sosContacts = sosDetailsModel.data.contacts;
        setState(() {
          dataFetched = true;
        });
        }
    // } catch (e){
    //   print('Exception while calling GET SOS DETAILS API: $e');
    //   return false;
    // }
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
        for (var element in (selectedContacts as UserContactsModel).contact) {
          contactsToAdd.add(SOSContact(name: element.name, phone: element.phone));
        }
        setState(() {
          sosContacts.addAll(contactsToAdd);
        });
      }
    });
  }

  Future<bool> updateSOSDetails() async{
    Map<String,dynamic> body = {
      'id' : sosDetailsModel.data.id,
      'messageText' : sosmsg.text,
      'userid' : Constants.userIDVal,
      'contacts' : jsonEncode(List.generate(sosContacts.length, (index) {
        return {
          'name': sosContacts[index].name,
          'phone': sosContacts[index].phone,
        };
      }))
      // <Map<String,String>>[],
    };
    // for (var element in sosContacts.contact) {
    //   body['contacts'].add({
    //     'name': element.name,
    //     'phone': element.phone,
    //   });
    // }

    // body['contacts'] = body['contacts'].toString();


    print('qqqqqqqqqqq $body');
    APICalls apiCalls = APICalls(
      // path: '$sosContactsURL/${Constants.userID}',
        path: sosContactsURL,
        body: body
    );
    // try{

      var response = await apiCalls.putData();
      if (response != null) {
        print('updated SOS : $response');
        if (response.isNotEmpty){
          return response['status'];
            // setState(() {
            //   sosDetailsModel = SOSDetailsModel.fromJSON(json: response);
            // });
            // return sosDetailsModel.status;
        }
      }
      return false;
    // }catch(e){
    //   print('Exception while calling PUT SOS DETAILS API: $e');
    //   return false;
    // }
  }
}
