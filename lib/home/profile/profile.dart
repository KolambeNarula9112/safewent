import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:softwent/home/orders/my_orders.dart';
import 'package:softwent/home/profile/edit_profile.dart';

import '../../constants/constants.dart';
import '../../styles/styles.dart';
import '../faqs/sos_details.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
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
        //       SvgPicture.asset(
        //         'assets/svg/coin.svg',
        //         height: 2.h,
        //       ),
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
              // Align(
              //   alignment: Alignment.center,
              //   child:
              Stack(
                clipBehavior: Clip.none,
                children: [
                  CircleAvatar(
                    backgroundColor: cancel1,
                    radius: 20.w,
                  ),
                  Positioned(
                    right: -10,
                    bottom: 0,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => EditProfileScreen()));
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: black,
                        shape: const CircleBorder(),
                      ),
                      child: const Icon(
                        Icons.edit,
                        color: white,
                      ),
                    ),
                  ),
                ],
              ),
              // ),
              SizedBox(height: 1.h),

              Text(
                Constants.name,
                style: normalTextSemiBold,
              ),
              Text('+91${Constants.countryCode}${Constants.phone}',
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
                          builder: (context) => const EditProfileScreen()));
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
                trailing: IconButton(
                  icon: const Icon(Icons.chevron_right),
                  onPressed: () {},
                ),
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
                trailing: IconButton(
                  icon: const Icon(Icons.chevron_right),
                  onPressed: () {
                    print(Constants.token);
                    // Navigator.push(context, MaterialPageRoute(builder: (context) => MyOrdersScreen()));
                  },
                ),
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
                    Icons.pin_drop,
                    color: primary1,
                  ),
                ),
                title: const Text(
                  'My Address',
                  style: normalTextSemiBold,
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.chevron_right),
                  onPressed: () {},
                ),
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
                    Icons.wallet_sharp,
                    color: primary1,
                  ),
                ),
                title: const Text(
                  'My Wallet',
                  style: normalTextSemiBold,
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.chevron_right),
                  onPressed: () {},
                ),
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
                    Icons.document_scanner,
                    color: primary1,
                  ),
                ),
                title: const Text(
                  'Terms & Conditions',
                  style: normalTextSemiBold,
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.chevron_right),
                  onPressed: () {},
                ),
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
                    Icons.question_mark,
                    color: primary1,
                  ),
                ),
                title: const Text(
                  'FAQs',
                  style: normalTextSemiBold,
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.chevron_right),
                  onPressed: () {},
                ),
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
                    Icons.logout,
                    color: cancel1,
                  ),
                ),
                title: Text(
                  'Logout',
                  style: normalTextSemiBold.copyWith(color: cancel1),
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.chevron_right),
                  onPressed: () {},
                ),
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
