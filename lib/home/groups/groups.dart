import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:softwent/api/api_calls.dart';
import 'package:softwent/home/groups/group_details.dart';

import '../../api/api_urls.dart';
import '../../constants/constants.dart';
import '../../constants/utils.dart';
// import '../../food.dart';
import '../../styles/styles.dart';
import '../notifications/notifications.dart';
import '../profile/profile.dart';
import '../store/order_details/cart_details.dart';
import 'package:badges/badges.dart' as badges;

class GroupsScreen extends StatefulWidget {
  const GroupsScreen({Key? key}) : super(key: key);

  @override
  State<GroupsScreen> createState() => _GroupsScreenState();
}

class _GroupsScreenState extends State<GroupsScreen> {
  int n = 0;
  @override
  void initState() {
    getGroups();
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: white,
          title: Text('GROUPS', style: heading5.copyWith(color: primary1)),
          automaticallyImplyLeading: false,
          elevation: 0,
          actions: [
            // IconButton(
            //   onPressed: () {
            //     // if (n > 0) {
            //     //   setState(() {
            //     //     n--;
            //     //   });
            //     // }
            //   },
            //   icon: const Icon(Icons.wallet, color: black, size: 20),
            // ),
            IconButton(
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const NotificationsScreen()));
              },
              icon: const Icon(
                Icons.notifications_none,
                color: black,
                size: 20,
              ),
            ),
            if (Constants.itemsInCart > 0)
              badges.Badge(
                showBadge: Constants.itemsInCart > 0,
                position: badges.BadgePosition.topEnd(top: 0, end: 0),
                badgeContent: Text(
                  Constants.itemsInCart.toString(),
                  style: TextStyle(color: white),
                ),
                child: IconButton(
                  onPressed: () async {
                    await getCart().then((cart) {
                      Constants.itemsInCart = cart.data.products.length;
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  CartDetailsScreen(cart: cart)));
                    });
                  },
                  icon: const Icon(Icons.shopping_cart, color: black, size: 20),
                ),
              ),
            IconButton(
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const ProfileScreen()));
              },
              icon: const Icon(
                Icons.person,
                color: black,
                size: 20,
              ),
            ),
          ],
        ),
        body: Center(
          child: SizedBox(
            height: 60.h,
            width: 90.w,
            child: CircleAvatar(
              radius: 45.w,
              backgroundColor: white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    'assets/svg/noGroups.svg',
                    height: 20.h,
                    colorFilter:
                        const ColorFilter.mode(primary8, BlendMode.modulate),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Text(
                    'Coming Soon...',
                    style: heading4.copyWith(color: primary1),
                  ),
                ],
              ),
            ),
          ),
        ),
        // n == 0
        //     ? Center(
        //         child: SizedBox(
        //           height: 35.h,
        //           width: 70.w,
        //           child: Column(
        //             children: [
        //               SvgPicture.asset(
        //                 'assets/svg/noGroups.svg',
        //                 height: 30.h,
        //               ),
        //               const Text(
        //                 'You do not have any groups',
        //                 style: normalTextMedium,
        //               ),
        //             ],
        //           ),
        //         ),
        //       )
        //     : ListView.builder(
        //         itemCount: n,
        //         shrinkWrap: true,
        //         itemBuilder: (context, index) {
        //           return ListTile(
        //             leading: Container(
        //               height: 50,
        //               width: 50,
        //               decoration: BoxDecoration(
        //                 color: gray9,
        //                 borderRadius: BorderRadius.circular(8),
        //               ),
        //               child: const Icon(
        //                 Icons.people,
        //                 color: gray4,
        //               ),
        //             ),
        //             title: Text(
        //               'Group Name $n',
        //               style: normalTextSemiBold,
        //             ),
        //             subtitle: Row(
        //                 children: List.generate(
        //                     9,
        //                     (index) => CircleAvatar(
        //                           radius: 10,
        //                           backgroundColor:
        //                               Colors.blue[100 * (index + 1)],
        //                         ))),
        //             trailing: IconButton(
        //               onPressed: () {
        //                 Navigator.push(
        //                     context,
        //                     MaterialPageRoute(
        //                         builder: (context) => GroupDetailsScreen()));
        //               },
        //               icon: const Icon(
        //                 Icons.chevron_right,
        //                 color: black,
        //               ),
        //             ),
        //           );
        //         }),

        // floatingActionButton: FloatingActionButton.extended(
        //   onPressed: () async {
        //     await addGroupDialog().then((groupName) async {
        //       if (groupName.isNotEmpty){
        //         log(groupName);
        //         await addGroup(groupName).then((value) {
        //           if (value){
        //             setState(() {});
        //           }
        //           ScaffoldMessenger.of(context).showSnackBar(
        //             SnackBar(
        //                 content: Text(value ? 'Group Added' : 'Something Went Wrong'),
        //               backgroundColor: value ? success1 : cancel1,
        //             )
        //           );
        //         });
        //       }
        //     });
        //     // Navigator.push(
        //     //     context,
        //     //     MaterialPageRoute(
        //     //         builder: (context) => FoodScreen()));
        //   },
        //   backgroundColor: primary1,
        //   elevation: 0,
        //   label: Text(
        //     'Add New',
        //     style: normalTextBold.copyWith(color: white),
        //   ),
        //   icon: const Icon(
        //     Icons.add,
        //     color: white,
        //   ),
        // ),
      ),
    );
  }

  Future<bool> getGroups() async {
    bool groupsfetched = false;
    APICalls apiCalls = APICalls(path: groupURL, body: {});
    await apiCalls.getData().then((response) {
      log(response.toString());
      if (response != null && response.containsKey('status')) {
        groupsfetched = response['status'].toLowerCase() == 'success';
      }
    });
    return groupsfetched;
  }

  Future<String> addGroupDialog() async {
    String grpnam = '';
    await showDialog<String>(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          String groupname = '';
          return AlertDialog(
            title: const Text('ADD GROUP'),
            content: TextField(
              decoration: const InputDecoration(
                  filled: true,
                  border: OutlineInputBorder(),
                  hintText: 'Enter Group Name Here'),
              maxLength: 50,
              onChanged: (s) {
                groupname = s;
              },
            ),
            actions: [
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop(groupname);
                },
                child: const Text('CONFIRM'),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop('');
                },
                child: const Text('CANCEL'),
              ),
            ],
          );
        }).then((value) {
      if (value != null) {
        grpnam = value;
      }
    });
    return grpnam;
  }

  Future<bool> addGroup(String groupname) async {
    bool groupAdded = false;
    APICalls apiCalls = APICalls(path: addGroupURL, body: {"name": groupname});
    await apiCalls.getData().then((response) {
      log(response.toString());
      if (response != null && response.containsKey('status')) {
        groupAdded = response['status'].toLowerCase() == 'success';
      }
    });
    return groupAdded;
  }
}

// FutureBuilder<GroupModel>(
//   future: getGroups(),
//   builder: (context, snapshot){
//     if (snapshot.hasError){
//       return Center(
//         child: Text('ERROR : ${snapshot.error}'),
//       );
//     }
//     else if (!snapshot.hasData){
//       return Center(
//         child: CircularProgressIndicator(),
//       );
//     }
//     else if (){
//       return SizedBox();
//     }
//     else {
//       return Center(
//         child: Text('Something Went Wrong'),
//       );
//     }
//   }
// )
