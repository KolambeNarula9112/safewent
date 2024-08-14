import 'dart:io';
// import 'package:circle_bottom_navigation_bar/circle_bottom_navigation_bar.dart';
// import 'package:circle_bottom_navigation_bar/widgets/tab_data.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar_item.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:softwent/api/api_urls.dart';
import 'package:softwent/home/blood/blood.dart';
import 'package:softwent/home/groups/groups.dart';
import 'package:softwent/home/scan/scan.dart';
import 'package:softwent/home/scan/scanner.dart';
import 'package:softwent/home/store/store.dart';
import 'package:softwent/home/vehicle/vehicle.dart';

import '../api/api_calls.dart';
import '../constants/constants.dart';
import '../constants/utils.dart';
import '../main.dart';
import '../styles/styles.dart';

class Home extends StatefulWidget {
  final int initialIndex;
    const Home({Key? key, this.initialIndex = 0}) : super(key: key);

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  TextEditingController searchFor = TextEditingController();

  int homeIndex = 0;
  bool cartFetched = false, wishlistFetched = false;

  setUpFirebaseMessage() {
    FirebaseMessaging.instance
        .subscribeToTopic(Constants.userIDVal)
        .then((value) {
      print("SUBSCRIBED :${Constants.userIDVal} ");
    });

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print("on messgae: ${message.data}");
      if (message.data['type'] == "SosCall") {
        print("on messgae: ${message.data}");
      }
      print('Got a message whilst in the foreground! ${message.data}');
    });
  }

  @override
  void initState() {
    fetchCart();
    // fetchWishlist();
    homeIndex=widget.initialIndex;
    setUpFirebaseMessage();
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    searchFor.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      // appBar: AppBar(
      //   automaticallyImplyLeading: false,
      //   backgroundColor: white,
      //   elevation: 0,
      //   title: SvgPicture.asset(
      //       'assets/svg/logoLinear.svg',
      //     // colorFilter: ColorFilter.mode(Colors.red, BlendMode.srcIn),
      //     height: 4.h,
      //   ),
      //   actions: [
      //     IconButton(onPressed: (){}, icon: const Icon(Icons.notifications_none, color: black,size: 20,)),
      //     IconButton(onPressed: (){}, icon: const Icon(Icons.shopping_cart, color: black,size: 20)),
      //     IconButton(onPressed: (){}, icon: const Icon(Icons.person, color: black, size: 20,)),
      //   ],
      //
      // ),
      body: homePageScreens[homeIndex],
      // Column(
      //   children: [
      //     Container(
      //       width: 90.w,
      //       height: 6.h,
      //       margin: EdgeInsets.symmetric(vertical: 2.h, horizontal: 5.w),
      //       padding: const EdgeInsets.all(5),
      //       decoration: BoxDecoration(
      //         color: background,
      //         border: Border.all(color: gray9, width: 1),
      //         borderRadius: BorderRadius.circular(32),
      //       ),
      //       child: Row(
      //         children: [
      //
      //           SizedBox(width: 2.w,),
      //
      // SizedBox(
      //   height: 6.h,
      //   width: 68.w,
      //   child: TextField(
      //     controller: searchFor,
      //     style: smallTextMedium,
      //     decoration: InputDecoration(
      //       border: InputBorder.none,
      //       hintStyle: smallTextRegular.copyWith(color: gray3),
      //       hintText: 'Search Products',
      //       icon: const Icon(Icons.search),
      //     ),
      //     keyboardType: TextInputType.emailAddress,
      //     onSubmitted: (s) {
      //       searchFor.text = s;
      //     },
      //   ),
      // ),
      //           const Spacer(),
      //           ElevatedButton(
      //             onPressed: () {  },
      //             style: ElevatedButton.styleFrom(
      //               shape: const CircleBorder(),
      //               backgroundColor: primary1,
      //             ),
      //             child: const Icon(Icons.filter_alt_outlined, color: white,),
      //           ),
      //         ],
      //       ),
      //     ),
      //     Flexible(
      //       child: GridView.builder(
      //         controller: ScrollController(),
      //         padding: EdgeInsets.all(5.w),
      //           gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      //             crossAxisCount: 2,
      //             mainAxisSpacing: 20,
      //             crossAxisSpacing: 20,
      //             childAspectRatio: 5/7
      //           ),
      //           shrinkWrap: true,
      //           itemCount: 15,
      //           itemBuilder: (BuildContext context, int index){
      //             return Column(
      //               mainAxisSize: MainAxisSize.min,
      //               crossAxisAlignment: CrossAxisAlignment.start,
      //               children: [
      //                 AspectRatio(
      //                   aspectRatio: 1,
      //                   child: GestureDetector(
      //                     onTap: (){
      //                       Navigator.push(context, MaterialPageRoute(builder: (context) => const ProductDetailsScreen()));
      //                     },
      //                     child: Container(
      //                       padding: const EdgeInsets.all(20),
      //                       decoration: BoxDecoration(
      //                         color: background,
      //                         border: Border.all(color: gray9, width: 1),
      //                         borderRadius: BorderRadius.circular(10),
      //                       ),
      //                       child: const ColoredBox(color: Color(0xFF123456),)
      //                     ),
      //                   ),
      //                 ),
      //                 const Text('Gray Motorcycle Helmet', style: normalTextMedium, overflow: TextOverflow.ellipsis,),
      //                 const Text('\$ 100.00', style: smallTextBold),
      //                 Row(
      //                   children: const[
      //                     Icon(Icons.star, color: pending1,),
      //                     Text('4.5', style: smallTextMedium,)
      //                   ],
      //                 ),
      //               ],
      //             );
      //           }
      //       ),
      //     ),
      //   ],
      // ),
      bottomNavigationBar: CurvedNavigationBar(
        index: homeIndex,
        animationDuration: const Duration(milliseconds: 250),
        backgroundColor: Colors.transparent,
        buttonBackgroundColor: primary1,
        color: primary1,
        height: 70,
        items: [
          CurvedNavigationBarItem(
            child: const Icon(
              Icons.directions_bus,
              color: gray10,
            ),
            label: 'Vehicle',
            labelStyle: normalTextRegular.copyWith(color: gray10),
          ),
          CurvedNavigationBarItem(
            child: const Icon(
              Icons.people,
              color: gray10,
            ),
            label: 'Groups',
            labelStyle: normalTextRegular.copyWith(color: gray10),
          ),
          CurvedNavigationBarItem(
            child: const Icon(
              Icons.qr_code_scanner,
              color: gray10,
            ),
            label: 'Scan',
            labelStyle: normalTextRegular.copyWith(color: gray10),
          ),
          CurvedNavigationBarItem(
            child: const Icon(
              Icons.water_drop,
              color: gray10,
            ),
            label: 'Blood',
            labelStyle: normalTextRegular.copyWith(color: gray10),
          ),
          CurvedNavigationBarItem(
            child: const Icon(
              Icons.store,
              color: gray10,
            ),
            label: 'Store',
            labelStyle: normalTextRegular.copyWith(color: gray10),
          ),
        ],
        onTap: (index) {
          setState(() {
            homeIndex = index;
          });
          // Handle button tap
        },
      ),
    );
  }

  static const List<Widget> homePageScreens = [
    VehicleScreen(),
    GroupsScreen(),
    // ScanScreen(),
    QRViewExample(),
    BloodScreen(),
    StoreScreen(),
  ];

  Future<void> fetchCart() async {
    await getCart().then((cart) {
      Constants.itemsInCart = cart.data.products.length;
    });
    if (mounted) {
      setState(() {
        cartFetched = true;
      });
    }
  }

  // Future<void> fetchWishlist() async {
  //   APICalls apiCalls = APICalls(path: wishlistURL, body: {});
  //
  //   try {
  //     var response = await apiCalls.getData();
  //     // print('token ${MyApp.token}');
  //     // print('getBloodRequestsResponse:  $response');
  //     if (response != null) {
  //       print(response);
  //       // bannerRequests = BannerRequests.fromJSON(json: response);
  //       // print('blood requests ${bloodRequests.data.length}');
  //       // print(bloodRequests.status);
  //       // print(bloodRequests.data);
  //
  //     }
  //   } catch (e) {
  //     print('Exception while calling GET WISHLIST API: $e');
  //   }
  //   if (mounted) {
  //     setState(() {
  //       wishlistFetched = true;
  //     });
  //   }
  // }
}
