import 'dart:developer';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:softwent/api/api_urls.dart';
import 'package:softwent/home/vehicle/link_vehicle.dart';
import 'package:softwent/home/vehicle/vehicle_details.dart';
import 'package:softwent/models/vehicles/vehicle_brand_model.dart';
import 'package:softwent/models/vehicles/vehicle_model_model.dart';
import 'package:softwent/models/vehicles/vehicle_type_model.dart';

import '../../api/api_calls.dart';
import '../../constants/constants.dart';
import '../../constants/utils.dart';
import '../../models/vehicles/user_vehicle.dart';
import '../../styles/styles.dart';
import '../notifications/notifications.dart';
import '../profile/profile.dart';
import '../store/order_details/cart_details.dart';
import 'add_vehicle.dart';
import 'package:badges/badges.dart' as badges;

class VehicleScreen extends StatefulWidget {
  const VehicleScreen({Key? key}) : super(key: key);

  @override
  State<VehicleScreen> createState() => _VehicleScreenState();
}

class _VehicleScreenState extends State<VehicleScreen> {
  late UserVehicleRequest userVehicleRequest;
  late VehicleTypeRequest vehicleTypeRequest;
  late VehicleBrandRequest vehicleBrandRequest;
  late VehicleModelRequest vehicleModelRequest;
  bool dataFetched = false,
      vehicleTypeFetched = false,
      vehicleBrandFetched = false,
      vehicleModelFetched = false;

  @override
  void initState() {
    fetchUserVehicles();
    fetchVehicleType();
    fetchVehicleBrand();
    fetchVehicleModel();
    super.initState();
  }

  String getVehicleModelName(String _id) {
    for (int i = 0; i < vehicleModelRequest.data.length; i++) {
      if (vehicleModelRequest.data[i].id == _id) {
        return vehicleModelRequest.data[i].name;
      }
    }
    return "";
  }

  Future<void> logout() async {
    await FirebaseMessaging.instance.unsubscribeFromTopic(Constants.userIDVal);
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear().then((value) {
      if (value) {
        Navigator.pushNamedAndRemoveUntil(
            context, '/login', (route) => route.isFirst);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: white,
          title: Text('VEHICLES', style: heading5.copyWith(color: primary1)),
          automaticallyImplyLeading: false,
          elevation: 0,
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
        body: dataFetched &&
                vehicleModelFetched &&
                vehicleBrandFetched &&
                vehicleTypeFetched
            ? userVehicleRequest.data.isEmpty
                ? Center(
                    child: SvgPicture.asset(
                      'assets/svg/noVehicles.svg',
                      height: 30.h,
                    ),
                  )
                : ListView.builder(
                    itemCount: userVehicleRequest.data.length,
                    shrinkWrap: true,
                    padding:
                        EdgeInsets.only(left: 5.w, right: 5.w, bottom: 10.h),
                    itemBuilder: (context, index) {
                      print(
                          'Vehicle Model ID: ${userVehicleRequest.data[index].vehicleModelId}');
                      print(
                          'Registration Number: ${userVehicleRequest.data[index].registrationNumber}');
                      debugPrint(
                          'Vehicle Model ID: ${userVehicleRequest.data[index].vehicleModelId}');
                      debugPrint(
                          'Registration Number: ${userVehicleRequest.data[index].registrationNumber}');
                      return Container(
                        padding: EdgeInsets.symmetric(vertical: 2.h),
                        decoration: const BoxDecoration(
                          border: Border(bottom: BorderSide(color: gray8)),
                        ),
                        child: Row(
                          children: [
                            Container(
                              height: 60,
                              width: 60,
                              margin: EdgeInsets.only(right: 5.w),
                              decoration: BoxDecoration(
                                color: gray9,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Icon(
                                Icons.people,
                                color: gray4,
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  getVehicleModelName(userVehicleRequest
                                      .data[index].vehicleModelId),
                                  style: normalTextSemiBold,
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 5, horizontal: 10),
                                  decoration: BoxDecoration(
                                    color: primary10,
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  child: Text(
                                      userVehicleRequest
                                          .data[index].registrationNumber
                                          .toUpperCase(),
                                      style: smallTextMedium.copyWith(
                                          color: primary2)),
                                ),
                              ],
                            ),
                            const Spacer(),
                            PopupMenuButton<int>(
                              onSelected: (int i) async {
                                if (i == 0) {
                                  //view
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              VehicleDetailsScreen(
                                                  userVehicleRequest
                                                      .data[index],
                                                  vehicleTypeRequest,
                                                  vehicleBrandRequest,
                                                  vehicleModelRequest)));
                                } else if (i == 1) {
                                  //link qr
                                  await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const LinkVehicleScreen(),
                                    ),
                                  ).then((qrcode) async {
                                  
                                    if (qrcode != null) {
                                      print('vehicle index: $index');
                                       print('Scanned QR code: $qrcode');
                                      await linkVehicle(
                                        id: userVehicleRequest.data[index].id,
                                        name: getVehicleModelName(
                                            userVehicleRequest
                                                .data[index].vehicleModelId),
                                        vehicleTypeId: userVehicleRequest
                                            .data[index].vehicleTypeId,
                                        vehicleBrandId: userVehicleRequest
                                            .data[index].vehicleBrandId,
                                        vehicleModelId: userVehicleRequest
                                            .data[index].vehicleModelId,
                                        registrationNumber: userVehicleRequest
                                            .data[index].registrationNumber,
                                        qrcodeId: qrcode,
                                        trackerId: userVehicleRequest
                                            .data[index].trackerId,
                                      );
                                    }
                                  });
                                } else if (i == 2) {
                                  //link tracker
                                } else if (i == 3) {
                                  //delete
                                  deleteUserVehicle(
                                      userVehicleRequest.data[index].id);
                                }
                              },
                              itemBuilder: (BuildContext context) =>
                                  <PopupMenuEntry<int>>[
                                const PopupMenuItem(
                                  value: 0,
                                  child: Text('View'),
                                ),
                                const PopupMenuItem(
                                  value: 1,
                                  child: Text('Link QR Code'),
                                ),
                                // const PopupMenuItem(
                                //   value: 2,
                                //   child: Text('Link Tracker'),
                                // ),
                                const PopupMenuItem(
                                  value: 3,
                                  child: Text('Delete'),
                                ),
                              ],
                            ),
                            // IconButton(
                            //   onPressed: (){
                            //   },
                            //   icon: const Icon(Icons.more_vert, color: black,),
                            // ),
                          ],
                        ),
                      );
                    })
            : const Center(
                child: CircularProgressIndicator(),
              ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () async {
            await Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => AddVehicleScreen(
                        vehicleTypeRequest,
                        vehicleBrandRequest,
                        vehicleModelRequest))).then((addedNew) {
              if (addedNew != null) {
                if (addedNew != null && addedNew) {
                  fetchUserVehicles();
                }
              }
            });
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

  Future<void> fetchUserVehicles() async {
    APICalls apiCalls = APICalls(path: myUserVehiclesURL, body: {});

    try {
      var response = await apiCalls.getData();
      if (response != null) {
        // log('+++++');
        // print(response);
        print('User Vehicles API response: $response');
        userVehicleRequest = UserVehicleRequest.fromJSON(json: response);
        print('User Vehicle data: ${userVehicleRequest.data}');
      }
    } catch (e) {
      print('Exception while calling GET USER VEHICLE API: $e');
    }
    if (mounted) {
      setState(() {
        dataFetched = true;
      });
    }
  }

  Future<void> fetchVehicleType() async {
    APICalls apiCalls = APICalls(path: vehicleTypeURL, body: {});

    try {
      var response = await apiCalls.getData();
      if (response != null) {
        print("Vehicle Type API response: $response");
        vehicleTypeRequest = VehicleTypeRequest.fromJSON(json: response);
        print("Vehicle Types: ${vehicleTypeRequest.data}");
      }
    } catch (e) {
      print('Exception while calling GET VEHICLE TYPE API: $e');
    }
    if (mounted) {
      setState(() {
        vehicleTypeFetched = true;
      });
    }
  }

  Future<void> fetchVehicleBrand() async {
    APICalls apiCalls = APICalls(path: vehicleBrandURL, body: {});

    try {
      var response = await apiCalls.getData();

      if (response != null) {
        int statusCode = response['statusCode'];
        var responseBody = response['body'];
        // statusCode = 401;
        if (statusCode == 401) {
          await logout();
          debugPrint("Unauthorized access. Logging out.");
        } else if (statusCode == 200) {
          debugPrint("vehiclebrand: $responseBody");
          vehicleBrandRequest =
              VehicleBrandRequest.fromJSON(json: responseBody);
          debugPrint("vehiclebrand: $responseBody");
        } else {
          debugPrint(
              'Failed to fetch vehicle brand data, status code: $statusCode');
        }
      }
    } catch (e) {
      print('Exception while calling GET VEHICLE BRAND API: $e');
    }

    if (mounted) {
      setState(() {
        vehicleBrandFetched = true;
      });
    }
  }

  Future<void> fetchVehicleModel() async {
    APICalls apiCalls = APICalls(path: vehicleModelURL, body: {});

    try {
      var response = await apiCalls.getData();
      // print('token ${MyApp.token}');
      // print('getBloodRequestsResponse:  $response');
      if (response != null) {
        print("Vehicle Model API response: $response");
        vehicleModelRequest = VehicleModelRequest.fromJSON(json: response);
        print("Vehicle Models: ${vehicleModelRequest.data}");
        // print('blood requests ${bloodRequests.data.length}');
        // print(bloodRequests.status);
        // print(vehicleModelRequest.data[0].name);
      }
    } catch (e) {
      print('Exception while calling GET VEHICLE MODEL API: $e');
    }
    if (mounted) {
      setState(() {
        vehicleModelFetched = true;
      });
    }
  }

  Future<void> deleteUserVehicle(String _id) async {
    setState(() {
      dataFetched = false;
    });
    APICalls apiCalls = APICalls(path: userVehicleURL, body: {'_id': _id});

    try {
      var response = await apiCalls.deleteData();
      // print('token ${MyApp.token}');
      // print('getBloodRequestsResponse:  $response');
      if (response != null) {
        print(response);
        // print('blood requests ${bloodRequests.data.length}');
        // print(bloodRequests.status);
        // print(bloodRequests.data);
      }
    } catch (e) {
      print('Exception while calling DELETE USER VEHICLE API: $e');
    }
    if (mounted) {
      fetchUserVehicles();
    }
  }

  Future<bool> linkVehicle({
  required String id,
  required String name,
  required String vehicleTypeId,
  required String vehicleBrandId,
  required String vehicleModelId,
  required String registrationNumber,
  required String qrcodeId,
  required String trackerId,
}) async {
  log('Linking vehicle with ID: $id');
  log('QR Code ID: $qrcodeId');
  APICalls apiCalls = APICalls(path: userVehicleURL, body: {
    "_id": id,
    "name": name,
    "vehicleTypeId": vehicleTypeId,
    "vehicleBrandId": vehicleBrandId,
    "vehicleModelId": vehicleModelId,
    "registrationNumber": registrationNumber,
    "qrcodeId": qrcodeId,
    "trackerId": trackerId,
  });

  bool vehicleLinked = false;
  String status = '';
  String message = '';

  await apiCalls.putData()?.then((response) {
    log('API Response: $response');
    if (response != null && response.containsKey('status')) {
      vehicleLinked = response['status'].toLowerCase() == 'success';
      status = response['status'];
      if (status.toLowerCase() == 'failed') {
        message = response['message'];
      }
    }
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(vehicleLinked ? 'Vehicle Linked' : '$status : $message'),
      backgroundColor: vehicleLinked ? success1 : cancel1,
    ));
  });

  return vehicleLinked;
}
}
