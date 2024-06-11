import 'dart:developer';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:softwent/home/orders/my_orders.dart';
import 'package:softwent/home/profile/edit_profile.dart';

import '../../api/api_calls.dart';
import '../../api/api_urls.dart';
import '../../constants/constants.dart';
import '../../main.dart';
import '../../styles/styles.dart';
import '../faqs/sos_details.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _switchValue = false;
  Future<void> deleteAccount() async {
    APICalls apiCalls = APICalls(
        // path: '$sosContactsURL/${Constants.userID}',
        path: '$deleteUserURL/${Constants.userIDVal}',
        body: {});
    try {
      var response = await apiCalls.deleteData(withHeader: true);

      if (response != null) {
        print('Delete User : $response');
      }
    } catch (e) {
      print('Exception while calling PUT SOS DETAILS API: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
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
        // actions: [
        //   Row(
        //     children: [
        // SvgPicture.asset(
        //   'assets/svg/coin.svg',
        //   height: 2.h,
        // ),
        //       const Text(
        //         '200',
        //         style: normalTextSemiBold,
        //       ),
        //       SizedBox(
        //         width: 5.w,
        //       ),
        //     ],
        //   ),
        // ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(left: 5.w, right: 5.w, bottom: 8.h),
          child: Column(
            children: [
              Container(
                height: 40.w,
                width: 40.w,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                ),
                clipBehavior: Clip.hardEdge,
                child: Constants.profilePicVal == "NULL"
                    ? Image.network(
                        "https://img.freepik.com/free-icon/user_318-804790.jpg")
                    : Image.network(
                        Constants.baseMediaURL + Constants.profilePicVal,
                        fit: BoxFit.cover,
                        errorBuilder: (context, object, stacktrace) {
                          return const Icon(
                            Icons.person,
                            size: 150,
                            color: Colors.white,
                          );
                        },
                      ),
              ),

              SizedBox(height: 1.h),

              Text(
                Constants.nameVal,
                style: normalTextSemiBold,
              ),
              Text('${Constants.countryCodeVal}${Constants.phoneVal}',
                  style: extraSmallTextSemiBold.copyWith(color: gray3)),
              SizedBox(
                height: 1.h,
              ),
              const Divider(
                thickness: 1,
              ),
              ListTile(
                leading: Container(
                  height: 12.w,
                  width: 12.w,
                  margin: EdgeInsets.only(right: 2.w, bottom: 2.w, top: 2.w),
                  decoration: BoxDecoration(
                    color: primary9,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.edit,
                    color: primary1,
                  ),
                ),
                title: const Text(
                  'Edit Profile',
                  style: normalTextSemiBold,
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => EditProfileScreen(
                                updated: () {
                                  setState(() {});
                                },
                              )));
                },
              ),
              const Divider(
                thickness: 1,
              ),
              ListTile(
                leading: Container(
                  height: 12.w,
                  width: 12.w,
                  margin: EdgeInsets.only(right: 2.w, bottom: 2.w, top: 2.w),
                  decoration: BoxDecoration(
                    color: primary9,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.person,
                    color: primary1,
                  ),
                ),
                title: const Text(
                  'SOS Contacts',
                  style: normalTextSemiBold,
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const SOSDetailsScreen()));
                },
              ),
              const Divider(
                thickness: 1,
              ),
              ListTile(
                leading: Container(
                  height: 12.w,
                  width: 12.w,
                  margin: EdgeInsets.only(right: 2.w, bottom: 2.w, top: 2.w),
                  decoration: BoxDecoration(
                    color: primary9,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.wallet,
                    color: primary1,
                  ),
                ),
                title: const Text(
                  'My Orders',
                  style: normalTextSemiBold,
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const MyOrdersScreen()));
                },
                
              ),
              const Divider(
                thickness: 1,
              ),
              ListTile(
                leading: Container(
                  height: 12.w,
                  width: 12.w,
                  margin: EdgeInsets.only(right: 2.w, bottom: 2.w, top: 2.w),
                  decoration: BoxDecoration(
                    color: primary9,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.wallet,
                    color: primary1,
                  ),
                ),
                title: const Text(
                  'Switch',
                  style: normalTextSemiBold,
                ),
                trailing: Switch(
                  value: _switchValue,
                  onChanged: (bool newValue) {
                    setState(() {
                      _switchValue = newValue;
                    });
                  },
                  activeColor: primary1,
                ),
                // onTap: () {
                //   Navigator.push(
                //       context,
                //       MaterialPageRoute(
                //           builder: (context) => const MyOrdersScreen()));
                // },
              ),

              const Divider(
                thickness: 1,
              ),
              ListTile(
                leading: Container(
                  height: 12.w,
                  width: 12.w,
                  margin: EdgeInsets.only(right: 2.w, bottom: 2.w, top: 2.w),
                  decoration: BoxDecoration(
                    color: cancel5,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.delete,
                    color: cancel1,
                  ),
                ),
                title: Text(
                  'Delete Account',
                  style: normalTextSemiBold.copyWith(color: cancel1),
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () async {
                  showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: const Text('Delete Account?'),
                          content: const Text(
                            'Are you sure you want to delete your account?',
                          ),
                          actions: <Widget>[
                            TextButton(
                              style: TextButton.styleFrom(
                                textStyle:
                                    Theme.of(context).textTheme.labelLarge,
                              ),
                              child: const Text('No'),
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                            ),
                            TextButton(
                              style: TextButton.styleFrom(
                                textStyle:
                                    Theme.of(context).textTheme.labelLarge,
                              ),
                              child: const Text('Yes'),
                              onPressed: () async {
                                await deleteAccount();
                                FirebaseMessaging.instance
                                    .unsubscribeFromTopic(Constants.userIDVal);
                                SharedPreferences prefs =
                                    await SharedPreferences.getInstance();
                                await prefs.clear().then((value) {
                                  if (value) {
                                    Navigator.pushNamedAndRemoveUntil(context,
                                        '/login', (route) => route.isFirst);
                                  }
                                });
                              },
                            ),
                          ],
                        );
                      });
                },
              ),
              const Divider(
                thickness: 1,
              ),
              // ListTile(
              //   leading: Container(
              //     height: 12.w,
              //     width: 12.w,
              //     margin: EdgeInsets.only(right: 2.w, bottom: 2.w, top: 2.w),
              //     decoration: BoxDecoration(
              //       color: primary9,
              //       borderRadius: BorderRadius.circular(8),
              //     ),
              //     child: const Icon(
              //       Icons.pin_drop,
              //       color: primary1,
              //     ),
              //   ),
              //   title: const Text(
              //     'My Address',
              //     style: normalTextSemiBold,
              //   ),
              //   trailing: const Icon(Icons.chevron_right),
              // ),
              // const Divider(
              //   thickness: 1,
              // ),
              // ListTile(
              //   leading: Container(
              //     height: 12.w,
              //     width: 12.w,
              //     margin: EdgeInsets.only(right: 2.w, bottom: 2.w, top: 2.w),
              //     decoration: BoxDecoration(
              //       color: primary9,
              //       borderRadius: BorderRadius.circular(8),
              //     ),
              //     child: const Icon(
              //       Icons.wallet_sharp,
              //       color: primary1,
              //     ),
              //   ),
              //   title: const Text(
              //     'My Wallet',
              //     style: normalTextSemiBold,
              //   ),
              //   trailing: const Icon(Icons.chevron_right),
              // ),
              // const Divider(
              //   thickness: 1,
              // ),
              //
              // ListTile(
              //   leading: Container(
              //     height: 12.w,
              //     width: 12.w,
              //     margin: EdgeInsets.only(right: 2.w, bottom: 2.w, top: 2.w),
              //     decoration: BoxDecoration(
              //       color: primary9,
              //       borderRadius: BorderRadius.circular(8),
              //     ),
              //     child: const Icon(
              //       Icons.document_scanner,
              //       color: primary1,
              //     ),
              //   ),
              //   title: const Text(
              //     'Terms & Conditions',
              //     style: normalTextSemiBold,
              //   ),
              //   trailing: IconButton(
              //     icon: Icon(Icons.chevron_right),
              //     onPressed: (){
              //       log(Constants.tokenVal);
              //     }
              //   ),
              // ),
              // const Divider(
              //   thickness: 1,
              // ),
              // ListTile(
              //   leading: Container(
              //     height: 12.w,
              //     width: 12.w,
              //     margin: EdgeInsets.only(right: 2.w, bottom: 2.w, top: 2.w),
              //     decoration: BoxDecoration(
              //       color: primary9,
              //       borderRadius: BorderRadius.circular(8),
              //     ),
              //     child: const Icon(
              //       Icons.question_mark,
              //       color: primary1,
              //     ),
              //   ),
              //   title: const Text(
              //     'FAQs',
              //     style: normalTextSemiBold,
              //   ),
              //   trailing: const Icon(Icons.chevron_right),
              // ),
              // const Divider(
              //   thickness: 1,
              // ),
              ListTile(
                leading: Container(
                  height: 12.w,
                  width: 12.w,
                  margin: EdgeInsets.only(right: 2.w, bottom: 2.w, top: 2.w),
                  decoration: BoxDecoration(
                    color: cancel5,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.logout,
                    color: cancel1,
                  ),
                ),
                title: Text(
                  'Logout',
                  style: normalTextSemiBold.copyWith(color: cancel1),
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () async {
                  FirebaseMessaging.instance
                      .unsubscribeFromTopic(Constants.userIDVal);
                  SharedPreferences prefs =
                      await SharedPreferences.getInstance();
                  await prefs.clear().then((value) {
                    if (value) {
                      Navigator.pushNamedAndRemoveUntil(
                          context, '/login', (route) => route.isFirst);
                    }
                  });
                },
              ),
            ],
          ),
        ),
      ),
      // floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      // floatingActionButton: FloatingActionButton.extended(
      //   onPressed: () {},
      //   label: Text(
      //     'Logout',
      //     style: normalTextBold.copyWith(color: cancel1),
      //   ),
      //   elevation: 0,
      //   backgroundColor: cancel5,
      //   extendedPadding: EdgeInsets.symmetric(horizontal: 35.w),
      // ),
    );
  }
}
