import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_static_maps_controller/google_static_maps_controller.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:softwent/models/blood/blood_request_model.dart';
import 'package:softwent/home/blood/create_blood_request.dart';
import 'package:softwent/styles/styles.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../api/api_calls.dart';
import '../../api/api_urls.dart';

import '../../constants/constants.dart';
import '../../constants/utils.dart';
import '../notifications/notifications.dart';
import '../profile/profile.dart';
import '../store/order_details/cart_details.dart';
import 'package:badges/badges.dart' as badges;

class BloodScreen extends StatefulWidget {
  const BloodScreen({Key? key}) : super(key: key);

  @override
  State<BloodScreen> createState() => _BloodScreenState();
}

class _BloodScreenState extends State<BloodScreen> {
  Blood requiredBloodType = Blood.all;

  bool dataFetched = false;
  late BloodRequests bloodRequests;
  bool isBloodRequestsAvaialableForSelectedBloodGroup = true;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    debugPrint('initState: Calling getBloodRequests()');
    getBloodRequests();
  }

  @override
  Widget build(BuildContext context) {
    debugPrint('build: dataFetched = $dataFetched');
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: white,
        elevation: 0,
        title: Text('BLOOD REQUEST', style: heading5.copyWith(color: primary1)),
        actions: [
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
      body: dataFetched
          ? Column(
              children: [
                SizedBox(
                  width: 100.w,
                  height: 7.h,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.all(1.h),
                    shrinkWrap: true,
                    children: List.generate(Blood.values.length, (index) {
                      return GestureDetector(
                        onTap: () {
                          requiredBloodType = Blood.values.elementAt(index);
                          debugPrint(
                              'Tapped on blood type: ${Constants.bloodTypes[index]}');
                          int bloodReqCount = 0;
                          for (int i = 0; i < bloodRequests.data.length; i++) {
                            if (requiredBloodType == Blood.all) {
                              bloodReqCount = bloodRequests.data.length;
                              break;
                            }
                            if (bloodRequests.data[i].bloodGroup ==
                                Constants.bloodTypes[requiredBloodType.index]) {
                              bloodReqCount++;
                            }
                          }
                          setState(() {
                            isBloodRequestsAvaialableForSelectedBloodGroup =
                                bloodReqCount > 0;
                          });
                        },
                        child: Container(
                          height: 3.h,
                          margin: EdgeInsets.symmetric(horizontal: 2.w),
                          padding: EdgeInsets.symmetric(
                              horizontal: 5.w, vertical: 5),
                          decoration: ShapeDecoration(
                            color: requiredBloodType.index == index
                                ? gray1
                                : gray10,
                            shape: const StadiumBorder(
                                side: BorderSide(color: gray9, width: 1)),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            Constants.bloodTypes[index],
                            style: requiredBloodType.index == index
                                ? smallTextSemiBold.copyWith(color: white)
                                : smallTextSemiBold,
                          ),
                        ),
                      );
                    }),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 1.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ElevatedButton.icon(
                        onPressed: () {
                          debugPrint('Navigating to CreateBloodRequestScreen');
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      CreateBloodRequestScreen(
                                          created: () async {
                                        debugPrint(
                                            'Blood request created, calling getBloodRequests()');
                                        await getBloodRequests();
                                      })));
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primary9,
                          shape: const StadiumBorder(),
                          side: const BorderSide(color: primary5, width: 1),
                          padding: const EdgeInsets.symmetric(
                              vertical: 10, horizontal: 20),
                          elevation: 0,
                        ),
                        icon: const Icon(
                          Icons.add,
                          color: primary1,
                        ),
                        label: Text(
                          'Request Blood',
                          style: normalTextMedium.copyWith(color: primary1),
                        ),
                      ),
                    ],
                  ),
                ),
                Flexible(
                  child: isBloodRequestsAvaialableForSelectedBloodGroup
                      ? ListView.builder(
                          itemCount: bloodRequests.data.length,
                          shrinkWrap: true,
                          padding: EdgeInsets.all(5.w),
                          reverse: true,
                          itemBuilder: (context, index) {
                            if (requiredBloodType == Blood.all ||
                                bloodRequests.data[index].bloodGroup ==
                                    Constants
                                        .bloodTypes[requiredBloodType.index]) {
                              debugPrint(
                                  'Displaying blood request: ${bloodRequests.data[index]}');
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text.rich(
                                    TextSpan(
                                      text: 'Required ',
                                      style: normalTextSemiBold,
                                      children: [
                                        TextSpan(
                                          text: bloodRequests
                                              .data[index].bloodGroup,
                                          style: mediumTextSemiBold.copyWith(
                                              color: primary1),
                                        ),
                                      ],
                                    ),
                                  ),
                                  ListTile(
                                    contentPadding: EdgeInsets.zero,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    title: Text(
                                      bloodRequests.data[index].user.name,
                                      style: smallTextSemiBold,
                                    ),
                                    subtitle: Text(
                                      '${bloodRequests.data[index].user.countryCode}  ${bloodRequests.data[index].user.phone}',
                                      style: extraSmallTextSemiBold.copyWith(
                                          color: gray3),
                                    ),
                                    trailing: ElevatedButton(
                                      onPressed: () {
                                        canLaunchUrl(Uri(
                                                scheme: 'tel',
                                                path:
                                                    '${bloodRequests.data[index].user.countryCode}${bloodRequests.data[index].user.phone}'))
                                            .then((value) {
                                          if (value) {
                                            launchUrl(Uri(
                                                scheme: 'tel',
                                                path:
                                                    '${bloodRequests.data[index].user.countryCode}${bloodRequests.data[index].user.phone}'));
                                          }
                                        });
                                      },
                                      style: ElevatedButton.styleFrom(
                                          backgroundColor: success5,
                                          elevation: 0),
                                      child: Text('Call',
                                          style: extraSmallTextMedium.copyWith(
                                              color: success1)),
                                    ),
                                  ),
                                  const Divider(),
                                  Text(
                                    bloodRequests.data[index].message,
                                    style:
                                        smallTextRegular.copyWith(color: gray3),
                                  ),
                                  Container(
                                    height: 20.h,
                                    margin: EdgeInsets.symmetric(vertical: 2.h),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(15),
                                      color: Colors.brown[(index + 1) * 100],
                                    ),
                                    child: StaticMap(
                                      googleApiKey:
                                          'AIzaSyBZFBvf9kj1_V5z1O9hGxFVwfhk9tYp5rs',
                                      width: 80.w,
                                      height: 20.h,
                                      zoom: 10,
                                      markers: [
                                        Marker(
                                          color: primary1,
                                          locations: [
                                            Location(
                                              double.tryParse(bloodRequests
                                                      .data[index]
                                                      .locationLatitude) ??
                                                  28.006618,
                                              double.tryParse(bloodRequests
                                                      .data[index]
                                                      .locationLongitude) ??
                                                  77.500901,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  const Divider(),
                                  SizedBox(height: 3.h),
                                ],
                              );
                            } else {
                              return const SizedBox.shrink();
                            }
                          },
                        )
                      : Center(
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
                                  'No Blood Requests Found',
                                  style: normalTextMedium,
                                ),
                              ],
                            ),
                          ),
                        ),
                ),
              ],
            )
          : const Center(child: CircularProgressIndicator()),
    );
  }

  Future<bool> getBloodRequests() async {
    debugPrint('getBloodRequests: Fetching data from API');
    APICalls apiCalls = APICalls(path: bloodRequestsURL, body: {});

    var response = await apiCalls.getData();
    debugPrint('getBloodRequestsResponse:  $response');

    if (response != null) {
      bloodRequests = BloodRequests.fromJSON(json: response);
      debugPrint('getBloodRequests: Parsed response successfully');
      setState(() {
        dataFetched = true;
      });
      if (bloodRequests.data.isEmpty) {
        debugPrint('getBloodRequests: No blood requests found');
        setState(() {
          isBloodRequestsAvaialableForSelectedBloodGroup = false;
        });
      }
      return bloodRequests.status;
    }
    debugPrint('getBloodRequests: Failed to fetch data from API');
    return false;
  }
}
