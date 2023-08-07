import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:softwent/home/groups/contacts.dart';
import '../../styles/styles.dart';

class GroupDetailsScreen extends StatefulWidget {
  const GroupDetailsScreen({Key? key}) : super(key: key);

  @override
  State<GroupDetailsScreen> createState() => _GroupDetailsScreenState();
}

class _GroupDetailsScreenState extends State<GroupDetailsScreen> {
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
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 5.w),
            child: CircleAvatar(
              radius: 20,
              backgroundColor: primary1,
              child: IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.check,
                  color: white,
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
                bottom: BorderSide(color: gray6, width: 1),
              ),
            ),
            child: Column(
              children: [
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
                        onPressed: () {},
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
                SizedBox(
                  height: 2.h,
                ),
                const Text(
                  'Group Name',
                  style: normalTextSemiBold,
                ),
                Text(
                  '121 Members',
                  style: extraSmallTextSemiBold.copyWith(color: gray3),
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
                backgroundColor: primary1,
                child: IconButton(
                  onPressed: () {
                    // Navigator.push(context, MaterialPageRoute(builder: (context) => AddContactsScreen()));
                  },
                  icon: const Icon(
                    Icons.add,
                    color: white,
                  ),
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
              itemCount: 15,
              shrinkWrap: true,
              itemBuilder: (context, i) {
                return ListTile(
                  leading: CircleAvatar(
                    radius: 10.w,
                    backgroundColor: cancel3,
                  ),
                  title: const Text(
                    'Abraham Lincoln',
                    style: smallTextSemiBold,
                  ),
                  subtitle: Text(
                    '+911234567890',
                    style: extraSmallTextSemiBold.copyWith(color: gray3),
                  ),
                  trailing: IconButton(
                    icon: Icon(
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
      ),
    );
  }
}
