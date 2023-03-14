import 'package:circle_bottom_navigation_bar/circle_bottom_navigation_bar.dart';
import 'package:circle_bottom_navigation_bar/widgets/tab_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:softwent/api/api_urls.dart';
import 'package:softwent/home/blood/blood.dart';
import 'package:softwent/home/groups/groups.dart';
import 'package:softwent/home/scan/scan.dart';
import 'package:softwent/home/store/store.dart';
import 'package:softwent/home/vehicle/vehicle.dart';

import '../api/api_calls.dart';
import '../constants/constants.dart';
import '../main.dart';
import '../styles/styles.dart';

class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  TextEditingController searchFor = TextEditingController();

  int homeIndex = 0;
  bool cartFetched = false, wishlistFetched = false;

  @override
  void initState() {
    fetchCart();
    fetchWishlist();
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
      //           SizedBox(
      //             height: 6.h,
      //             width: 68.w,
      //             child: TextField(
      //               controller: searchFor,
      //               style: smallTextMedium,
      //               decoration: InputDecoration(
      //                 border: InputBorder.none,
      //                 hintStyle: smallTextRegular.copyWith(color: gray3),
      //                 hintText: 'Search Products',
      //                 icon: const Icon(Icons.search),
      //               ),
      //               keyboardType: TextInputType.emailAddress,
      //               onSubmitted: (s) {
      //                 searchFor.text = s;
      //               },
      //             ),
      //           ),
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
      bottomNavigationBar: CircleBottomNavigationBar(
        initialSelection: homeIndex,
        barHeight: 100,
        // barHeight: MediaQuery.of(context).viewPadding.bottom > 0 ? 67 : 10.h,
        // arcHeight: MediaQuery.of(context).viewPadding.bottom > 0 ? 67 : 10.h,
        // itemTextOff: MediaQuery.of(context).viewPadding.bottom > 0 ? 0 : 1,
        // itemTextOn: MediaQuery.of(context).viewPadding.bottom > 0 ? 0 : 1,
        circleSize: 75.0,
        circleOutline: 0,
        arcWidth: 50,
        blurShadowRadius: 50.0,
        circleColor: primary1,
        activeIconColor: white,
        inactiveIconColor: primary1,
        textColor: primary1,
        tabs: getTabsData(),
        onTabChangedListener: (index) => setState(() => homeIndex = index),
      ),

      /*BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: homeIndex,
        onTap: (i){
          setState(() {
            homeIndex = i;
          });
        },
        selectedItemColor: primary1,
        unselectedItemColor: gray3,
        showUnselectedLabels: false,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.directions_bus), label: 'Vehicle'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Groups'),
          BottomNavigationBarItem(icon: Icon(Icons.qr_code_scanner), label: 'Scan'),
          BottomNavigationBarItem(icon: Icon(Icons.water_drop), label: 'Blood'),
          BottomNavigationBarItem(icon: Icon(Icons.store), label: 'Store'),
        ],
      ),*/
    );
  }

  static const List<Widget> homePageScreens = [
    VehicleScreen(),
    GroupsScreen(),
    ScanScreen(),
    BloodScreen(),
    StoreScreen(),
  ];

  List<TabData> getTabsData() {
    return [
      TabData(
        icon: Icons.directions_bus,
        iconSize: 25.0,
        title: 'Vehicle',
        fontSize: 12,
        fontWeight: FontWeight.bold,
      ),
      TabData(
        icon: Icons.people,
        iconSize: 25,
        title: 'Groups',
        fontSize: 12,
        fontWeight: FontWeight.bold,
      ),
      TabData(
        icon: Icons.qr_code_scanner,
        iconSize: 25,
        title: 'Scan',
        fontSize: 12,
        fontWeight: FontWeight.bold,
      ),
      TabData(
        icon: Icons.water_drop,
        iconSize: 25,
        title: 'Blood',
        fontSize: 12,
        fontWeight: FontWeight.bold,
      ),
      TabData(
        icon: Icons.store,
        iconSize: 25,
        title: 'Store',
        fontSize: 12,
        fontWeight: FontWeight.bold,
      ),
    ];
  }

  Future<void> fetchCart() async {
    APICalls apiCalls = APICalls(path: cartURL, body: {"_id": Constants.userIDVal});

    try {
      var response = await apiCalls.getData();
      // print('token ${MyApp.token}');
      // print('getBloodRequestsResponse:  $response');
      if (response != null) {
        print(response);
        // bannerRequests = BannerRequests.fromJSON(json: response);
        // print('blood requests ${bloodRequests.data.length}');
        // print(bloodRequests.status);
        // print(bloodRequests.data);

      }
    } catch (e) {
      print('Exception while calling GET CART API: $e');
    }
    if (mounted) {
      setState(() {
        cartFetched = true;
      });
    }
  }

  Future<void> fetchWishlist() async {
    APICalls apiCalls = APICalls(path: wishlistURL, body: {});

    try {
      var response = await apiCalls.getData();
      // print('token ${MyApp.token}');
      // print('getBloodRequestsResponse:  $response');
      if (response != null) {
        print(response);
        // bannerRequests = BannerRequests.fromJSON(json: response);
        // print('blood requests ${bloodRequests.data.length}');
        // print(bloodRequests.status);
        // print(bloodRequests.data);

      }
    } catch (e) {
      print('Exception while calling GET WISHLIST API: $e');
    }
    if (mounted) {
      setState(() {
        wishlistFetched = true;
      });
    }
  }
}
