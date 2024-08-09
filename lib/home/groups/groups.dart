import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:softwent/api/api_calls.dart';
import 'package:softwent/home/groups/group_details.dart';
import '../../api/api_urls.dart';
import '../../constants/constants.dart';
import '../../constants/utils.dart';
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
  List<Map<String, dynamic>> groupNames = [];
  Set<String> groupNameSet = {};

  @override
  void initState() {
    super.initState();
    getGroups();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      backgroundColor: Colors.white,
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text('Groups ',
            style: TextStyle(
                color: primary1, fontSize: 22, fontWeight: FontWeight.w600)),
        title: const Text('Groups ',
            style: TextStyle(
                color: primary1, fontSize: 22, fontWeight: FontWeight.w600)),
        automaticallyImplyLeading: false,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () {
              if (groupNames.isNotEmpty) {
                setState(() {
                  groupNames.removeLast();
                });
              }
            },
            icon: const Icon(Icons.wallet, color: Colors.black, size: 20),
          ),
          IconButton(
            onPressed: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const NotificationsScreen()));
            },
            icon: const Icon(
              Icons.notifications_none,
              color: Colors.black,
              size: 20,
            ),
          ),
          if (Constants.itemsInCart > 0)
            badges.Badge(
              showBadge: Constants.itemsInCart > 0,
              position: badges.BadgePosition.topEnd(top: 0, end: 0),
              badgeContent: Text(
                Constants.itemsInCart.toString(),
                style: const TextStyle(color: Colors.white),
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
                icon: const Icon(Icons.shopping_cart,
                    color: Colors.black, size: 20),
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
              color: Colors.black,
              size: 20,
            ),
          ),
        ],
      ),
      body: groupNames.isEmpty
          ? Center(
              child: SizedBox(
                height: 35.h,
                width: 70.w,
                child: Column(
                  children: [
                    SvgPicture.asset(
                      'assets/svg/noGroups.svg',
                      height: 30.h,
                    ),
                    const Text(
                      "Coming Soon.....",
                      style: TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              ),
            )
          : ListView.builder(
              itemCount: groupNames.length,
              shrinkWrap: true,
              itemBuilder: (context, index) {
                print('Group name type: ${groupNames[index].runtimeType}');

                String groupName =
                    groupNames[index]['group']['name'] ?? 'Unknown Group';
                String groupId =
                    groupNames[index]['group']['_id'] ?? 'Unknown ID';

                return ListTile(
                  leading: Container(
                    height: 44,
                    width: 44,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.person,
                      color: Colors.grey,
                      size: 25,
                    ),
                  ),
                  title: Text(
                    groupName,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                  subtitle: Row(
                    children: List.generate(
                      9,
                      (index) => CircleAvatar(
                        radius: 10,
                        backgroundColor: Colors.green[100 * (index + 1)],
                      ),
                    ),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Container(
                          width: 20,
                          height: 20,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: primary1,
                          ),
                          child: Center(
                            child: IconButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => GroupDetailsScreen(
                                      groupName: groupName,
                                      groupId: groupId,
                                    ),
                                  ),
                                );
                              },
                              icon: Transform.translate(
                                offset: const Offset(-6, -7),
                                child: const Icon(
                                  Icons.chevron_right,
                                  color: Colors.white, // Icon color
                                  size: 18,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      // const SizedBox(width: 8), // Add some space between icons
                      // Container(
                      //   width: 20,
                      //   height: 20,
                      //   margin: EdgeInsets.only(right: 10, bottom: 15),
                      //   child: IconButton(
                      //     onPressed: () async {
                      //       bool success = await deleteGroup(groupId);
                      //       if (success) {
                      //         setState(() {
                      //           groupNames.removeAt(index);
                      //           groupNameSet.remove(groupName.toLowerCase());
                      //         });
                      //         ScaffoldMessenger.of(context).showSnackBar(
                      //           const SnackBar(
                      //             content: Text('Group Deleted'),
                      //             backgroundColor: Colors.green,
                      //           ),
                      //         );
                      //       } else {
                      //         ScaffoldMessenger.of(context).showSnackBar(
                      //           const SnackBar(
                      //             content: Text('Failed to delete group'),
                      //             backgroundColor: Colors.red,
                      //           ),
                      //         );
                      //       }
                      //     },
                      //     icon: const Icon(
                      //       Icons.delete,
                      //       color: primary1,
                      //     ),
                      //   ),
                      // ),

                      // IconButton(
                      //   icon: const Icon(
                      //     Icons.delete,
                      //     color: Colors.red, // Color for the delete icon
                      //     size: 20,
                      //   ),
                      //   onPressed: () {
                      //     // Handle delete action
                      //     // showDialog(
                      //     //   context: context,
                      //     //   builder: (context) => AlertDialog(
                      //     //     title: const Text('Confirm Delete'),
                      //     //     content: const Text('Are you sure you want to delete this group?'),
                      //     //     actions: [
                      //     //       // TextButton(
                      //     //       //   onPressed: () {
                      //     //       //     // Perform the delete operation here
                      //     //       //     // For example, remove the group from the list
                      //     //       //     // groupNames.removeAt(index);
                      //     //       //     // Notify the UI to rebuild
                      //     //       //     Navigator.of(context).pop();
                      //     //       //   },
                      //     //       //   child: const Text('Yes'),
                      //     //       // ),
                      //     //       // TextButton(
                      //     //       //   onPressed: () {
                      //     //       //     Navigator.of(context).pop();
                      //     //       //   },
                      //     //       //   child: const Text('No'),
                      //     //       // ),
                      //     //     ],
                      //     //   ),
                      //     // );
                      //   },
                      // ),
                    ],
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          // Show dialog to add a new group
          String? newGroupName = await addGroupDialog();
          if (newGroupName != null && newGroupName.isNotEmpty) {
            if (groupNameSet.contains(newGroupName.toLowerCase())) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Group already exists'),
                  backgroundColor: Colors.red,
                ),
              );
            } else {
              bool success = await addGrouppost(newGroupName);
              if (success) {
                setState(() {
                  // Assuming the new group is a map with 'group' key
                  groupNames.add({
                    'group': {'name': newGroupName, '_id': generateGroupId()}
                  });
                  groupNameSet.add(newGroupName.toLowerCase());
                });
                getGroups();
              }
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content:
                      Text(success ? 'Group Added' : 'Something Went Wrong'),
                  backgroundColor: success ? Colors.green : Colors.red,
                ),
              );
            }
          }
        },
        backgroundColor: primary1,
        elevation: 0,
        // shape: const RoundedRectangleBorder(
        //     borderRadius: BorderRadius.all(Radius.circular(5))),
        label: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const Icon(
              Icons.add,
              color: Colors.white,
              size: 20,
            ),
            const SizedBox(
              width: 5,
            ),
            Text(
              'Add New',
              style: normalTextBold.copyWith(color: white),
              //style: extraSmallTextSemiBold.copyWith(color: white),
            ),
          ],
        ),
      ),
    ));
  }

  Future<bool> deleteGroup(String groupId) async {
    bool groupDeleted = false;
    APICalls apiCalls = APICalls(path: '$deletegroup/$groupId', body: {});

    final response = await apiCalls.deleteData();
    if (response != null && response.containsKey('success')) {
      if (response['success'] == true) {
        groupDeleted = true;
        print('Group Deleted successfully:$groupId');
      } else {
        print('Failed to delete group: ${response['message']}');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(response['message'])),
        );
      }
    } else {
      print('Error deleting group');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to delete group')),
      );
    }
    return groupDeleted;
  }

  Future<void> getGroups() async {
    String userId = Constants.userIDVal;
    print('User ID: $userId');

    String groupsUrl = 'api/groups/$userId';
    print('----------Groups URL: $groupsUrl');
    print("---------userId:$userId");

    APICalls apiCalls = APICalls(path: groupsUrl, body: {});
    await apiCalls.getData().then((response) {
      print('API response: $response');
      groupNames = [];
      groupNameSet.clear();
      if (response != null &&
          response['body'].containsKey('success') &&
          response['body']['success'] == true) {
        setState(() {
          // Assuming response['data'] is a list of group names
          for (var group in response['body']['data']) {
            String groupName = group['group']['name'];
            if (!groupNameSet.contains(groupName.toLowerCase())) {
              groupNames.add(group);
              groupNameSet.add(groupName.toLowerCase());
            }
          }
          print('Group names: $groupNames');
          for (var group in groupNames) {
            String groupId = group['group']['_id'];
            print('Group ID: $groupId Type: ${groupId.runtimeType}');
          }
        });
      } else {
        print('API response does not contain data');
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

  Future<String?> addGroupDialog() async {
    String? groupName = await showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        String groupname = '';
        return AlertDialog(
          title: const Text(
            'ADD GROUP',
            style: mediumTextSemiBold,
          ),
          backgroundColor: Colors.white,
          content: Container(
            height: 60,
            child: TextField(
              decoration: InputDecoration(
                filled: true,
                border: OutlineInputBorder(
                    borderSide:
                        BorderSide(color: Colors.black.withOpacity(0.1))),
                hintText: 'Enter Group Name Here',
                hintStyle: extraSmallTextMedium.copyWith(
                    color: Colors.black.withOpacity(0.5)),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5.0),
                  borderSide: BorderSide(color: Colors.black.withOpacity(0.2)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5.0),
                  borderSide: BorderSide(color: Colors.black.withOpacity(0.2)),
                ),
              ),
              maxLength: 50,
              onChanged: (s) {
                groupname = s;
              },
            ),
          title: const Text(
            'ADD GROUP',
            style: mediumTextSemiBold,
          ),
          backgroundColor: Colors.white,
          content: Container(
            height: 60,
            child: TextField(
              decoration: InputDecoration(
                filled: true,
                border: OutlineInputBorder(
                    borderSide:
                        BorderSide(color: Colors.black.withOpacity(0.1))),
                hintText: 'Enter Group Name Here',
                hintStyle: extraSmallTextMedium.copyWith(
                    color: Colors.black.withOpacity(0.5)),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5.0),
                  borderSide: BorderSide(color: Colors.black.withOpacity(0.2)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5.0),
                  borderSide: BorderSide(color: Colors.black.withOpacity(0.2)),
                ),
              ),
              maxLength: 50,
              onChanged: (s) {
                groupname = s;
              },
            ),
          ),
          actions: [
            Row(
              children: [
                const SizedBox(
                  width: 10,
                ),
                Container(
                  width: 95,
                  height: 40,
                  decoration: const BoxDecoration(
                      color: primary1,
                      shape: BoxShape.rectangle,
                      borderRadius: BorderRadius.all(Radius.circular(34))),
                  child:  Center(
                      child: Text(
                    'Confirm',
                    style: normalTextSemiBold.copyWith(color: Colors.white)
                  )),
                ),
                const SizedBox(
                  width: 20,
                ),
                Container(
                  width: 95,
                  height: 40,
                  decoration:  BoxDecoration(
                      color: primary1.withOpacity(0.1),
                      shape: BoxShape.rectangle,
                      borderRadius: BorderRadius.all(Radius.circular(34))),
                       child:  Center(
                      child: Text(
                    'Cancel',
                    style: normalTextSemiBold.copyWith(color: primary1)
                  )),
                )
              ],
            ),

            // ElevatedButton(
            //   onPressed: () async {
            //     if (groupname.isNotEmpty) {
            //       Navigator.of(context).pop(groupname);
            //     }
            //   },
            //   child: const Text('CONFIRM'),
            // ),
            // ElevatedButton(
            //   onPressed: () {
            //     Navigator.of(context).pop('');
            //   },
            //   child: const Text('CANCEL'),
            // ),
          ],
        );
      },
    );

    return groupName;
  }

  Future<bool> addGrouppost(String groupname) async {
    bool groupAdded = false;
    APICalls apiCalls = APICalls(path: groupURL, body: {"name": groupname});
    print("Added Group Name: $groupname");

    try {
      var response = await apiCalls.postData();

      if (response != null &&
          response.containsKey('success') &&
          response['success'] == true) {
        groupAdded = true;
        print("Group added successfully: $groupname");
      } else {
        print("Failed to add group. Response: $response");
      }
    } catch (error) {
      print("POST REQUEST ERROR: $error");
    }

    return groupAdded;
  }

  String generateGroupId() {
    return DateTime.now().millisecondsSinceEpoch.toString();
  }

  Future<bool> deleteGroup(String groupId) async {
    bool groupDeleted = false;
    APICalls apiCalls = APICalls(path: '$deletegroup/$groupId', body: {});

    final response = await apiCalls.deleteData();
    if (response != null && response.containsKey('success')) {
      if (response['success'] == true) {
        groupDeleted = true;
        print('Group Deleted successfully:$groupId');
      } else {
        print('Failed to delete group: ${response['message']}');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(response['message'])),
        );
      }
    } else {
      print('Error deleting group');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to delete group')),
      );
    }
    return groupDeleted;
  }
}
