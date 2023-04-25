import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:softwent/home/groups/group_details.dart';

import '../../constants/constants.dart';
import '../../constants/utils.dart';
// import '../../food.dart';
import '../../styles/styles.dart';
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
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: white,
          title: Text('GROUPS', style: heading5.copyWith(color: primary1)),
          automaticallyImplyLeading: false,
          elevation: 0,
          actions: [
            IconButton(
              onPressed: () {
                if (n > 0) {
                  setState(() {
                    n--;
                  });
                }
              },
              icon: const Icon(Icons.wallet, color: black, size: 20),
            ),
            IconButton(
              onPressed: () {
                setState(() {
                  n++;
                });
              },
              icon: const Icon(
                Icons.notifications_none,
                color: black,
                size: 20,
              ),
            ),
            badges.Badge(
              showBadge: Constants.itemsInCart > 0,
              position: badges.BadgePosition.topEnd(top: 0, end: 0),
              badgeContent: Text(Constants.itemsInCart.toString(), style: TextStyle(color: white),),
              child: IconButton(
                onPressed: () async{
                  await getCart().then((cart){
                    Constants.itemsInCart = cart.data.products.length;
                    Navigator.push(context, MaterialPageRoute(builder: (context) => CartDetailsScreen(cart: cart)));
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
        body: n == 0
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
                        'You do not have any groups',
                        style: normalTextMedium,
                      ),
                    ],
                  ),
                ),
              )
            : ListView.builder(
                itemCount: n,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                        color: gray9,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.people,
                        color: gray4,
                      ),
                    ),
                    title: const Text(
                      'Group Name',
                      style: normalTextSemiBold,
                    ),
                    subtitle: Row(
                        children: List.generate(
                            9,
                            (index) => CircleAvatar(
                                  radius: 10,
                                  backgroundColor:
                                      Colors.blue[100 * (index + 1)],
                                ))),
                    trailing: IconButton(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => GroupDetailsScreen()));
                      },
                      icon: const Icon(
                        Icons.chevron_right,
                        color: black,
                      ),
                    ),
                  );
                }),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () {
            // Navigator.push(
            //     context,
            //     MaterialPageRoute(
            //         builder: (context) => FoodScreen()));
          },
          backgroundColor: primary1,
          elevation: 0,
          label: Text(
            'Add New',
            style: normalTextBold.copyWith(color: white),
          ),
          icon: const Icon(
            Icons.add,
            color: white,
          ),
        ),
      ),
    );
  }
}
